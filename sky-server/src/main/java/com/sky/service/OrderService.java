package com.sky.service;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.sky.constant.MessageConstant;
import com.sky.context.BaseContext;
import com.sky.dto.*;
import com.sky.entity.*;
import com.sky.exception.AddressBookBusinessException;
import com.sky.exception.OrderBusinessException;
import com.sky.exception.ShoppingCartBusinessException;
import com.sky.mapper.*;
import com.sky.result.PageResult;
import com.sky.vo.OrderPaymentVO;
import com.sky.vo.OrderStatisticsVO;
import com.sky.vo.OrderSubmitVO;
import com.sky.vo.OrderVO;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Service
public class OrderService {

    @Autowired
    private OrderMapper orderMapper;
    @Autowired
    private OrderDetailMapper orderDetailMapper;
    @Autowired
    private AddressBookMapper addressBookMapper;
    @Autowired
    private ShoppingCartMapper shoppingCartMapper;
    @Autowired
    private UserMapper userMapper;

    /**
     * 用户下单
     */
    @Transactional
    public OrderSubmitVO submit(OrdersSubmitDTO ordersSubmitDTO) {
        Long userId = BaseContext.getCurrentId();
        List<ShoppingCart> cartList = shoppingCartMapper.listByUserId(userId);
        if (cartList == null || cartList.isEmpty()) {
            throw new ShoppingCartBusinessException(MessageConstant.SHOPPING_CART_IS_NULL);
        }

        AddressBook addressBook = addressBookMapper.getById(ordersSubmitDTO.getAddressBookId());
        if (addressBook == null) {
            throw new AddressBookBusinessException(MessageConstant.ADDRESS_BOOK_IS_NULL);
        }

        Orders orders = new Orders();
        BeanUtils.copyProperties(ordersSubmitDTO, orders);

        // 金额以购物车为准，避免前端传错
        BigDecimal cartTotal = BigDecimal.ZERO;
        for (ShoppingCart cart : cartList) {
            cartTotal = cartTotal.add(cart.getAmount().multiply(BigDecimal.valueOf(cart.getNumber())));
        }
        BigDecimal packAmount = ordersSubmitDTO.getPackAmount() == null
                ? BigDecimal.ZERO : BigDecimal.valueOf(ordersSubmitDTO.getPackAmount());
        orders.setAmount(cartTotal.add(packAmount));
        orders.setNumber(String.valueOf(System.currentTimeMillis()));
        orders.setStatus(Orders.PENDING_PAYMENT);
        orders.setUserId(userId);
        orders.setOrderTime(LocalDateTime.now());
        orders.setPayStatus(0);
        orders.setPhone(addressBook.getPhone());
        orders.setConsignee(addressBook.getConsignee());
        orders.setAddress(buildAddress(addressBook));
        User user = userMapper.getById(userId);
        orders.setUserName(user == null ? "微信用户" : user.getName());
        orderMapper.insert(orders);
        List<OrderDetail> orderDetails = new ArrayList<>();
        for (ShoppingCart cart : cartList) {
            OrderDetail detail = new OrderDetail();
            BeanUtils.copyProperties(cart, detail);
            detail.setId(null);
            detail.setOrderId(orders.getId());
            orderDetails.add(detail);
        }
        orderDetailMapper.insertBatch(orderDetails);

        shoppingCartMapper.deleteByUserId(userId);

        return OrderSubmitVO.builder()
                .id(orders.getId())
                .orderNumber(orders.getNumber())
                .orderAmount(orders.getAmount())
                .orderTime(orders.getOrderTime())
                .build();
    }

    private String buildAddress(AddressBook addressBook) {
        StringBuilder sb = new StringBuilder();
        append(sb, addressBook.getProvinceName());
        append(sb, addressBook.getCityName());
        append(sb, addressBook.getDistrictName());
        append(sb, addressBook.getDetail());
        return sb.toString();
    }

    private void append(StringBuilder sb, String value) {
        if (value != null) {
            sb.append(value);
        }
    }

    /**
     * 模拟支付
     */
    public OrderPaymentVO payment(OrdersPaymentDTO ordersPaymentDTO) {
        Orders orders = orderMapper.getByNumber(ordersPaymentDTO.getOrderNumber());
        if (orders == null) {
            throw new OrderBusinessException(MessageConstant.ORDER_NOT_FOUND);
        }
        Orders update = new Orders();
        update.setId(orders.getId());
        update.setStatus(Orders.TO_BE_CONFIRMED);
        update.setPayStatus(1);
        update.setCheckoutTime(LocalDateTime.now());
        update.setPayMethod(ordersPaymentDTO.getPayMethod());
        orderMapper.update(update);

        return OrderPaymentVO.builder()
                .nonceStr("mock_nonce")
                .paySign("mock_sign")
                .timeStamp(String.valueOf(System.currentTimeMillis()))
                .signType("RSA")
                .packageStr("prepay_id=mock")
                .build();
    }

    /**
     * 用户历史订单
     */
    public PageResult historyOrders(int page, int pageSize, Integer status) {
        OrdersPageQueryDTO dto = new OrdersPageQueryDTO();
        dto.setPage(page);
        dto.setPageSize(pageSize);
        dto.setStatus(status);
        dto.setUserId(BaseContext.getCurrentId());
        PageHelper.startPage(page, pageSize);
        Page<Orders> ordersPage = (Page<Orders>) orderMapper.pageQuery(dto);
        List<OrderVO> list = new ArrayList<>();
        for (Orders orders : ordersPage.getResult()) {
            list.add(toOrderVO(orders));
        }
        return new PageResult(ordersPage.getTotal(), list);
    }

    public OrderVO detail(Long id) {
        Orders orders = orderMapper.getById(id);
        if (orders == null) {
            throw new OrderBusinessException(MessageConstant.ORDER_NOT_FOUND);
        }
        return toOrderVO(orders);
    }

    private OrderVO toOrderVO(Orders orders) {
        OrderVO orderVO = new OrderVO();
        BeanUtils.copyProperties(orders, orderVO);
        List<OrderDetail> details = orderDetailMapper.getByOrderId(orders.getId());
        orderVO.setOrderDetailList(details);
        StringBuilder sb = new StringBuilder();
        if (details != null) {
            for (OrderDetail detail : details) {
                sb.append(detail.getName()).append("*").append(detail.getNumber()).append(";");
            }
        }
        orderVO.setOrderDishes(sb.toString());
        return orderVO;
    }

    /**
     * 用户取消订单
     */
    public void cancel(Long id) {
        Orders orders = orderMapper.getById(id);
        if (orders == null) {
            throw new OrderBusinessException(MessageConstant.ORDER_NOT_FOUND);
        }
        if (orders.getStatus() > Orders.TO_BE_CONFIRMED) {
            throw new OrderBusinessException(MessageConstant.ORDER_STATUS_ERROR);
        }
        Orders update = new Orders();
        update.setId(id);
        update.setStatus(Orders.CANCELLED);
        update.setCancelReason("用户取消");
        update.setCancelTime(LocalDateTime.now());
        orderMapper.update(update);
    }

    /**
     * 再来一单
     */
    public void repetition(Long id) {
        List<OrderDetail> details = orderDetailMapper.getByOrderId(id);
        Long userId = BaseContext.getCurrentId();
        for (OrderDetail detail : details) {
            ShoppingCart cart = ShoppingCart.builder()
                    .name(detail.getName())
                    .image(detail.getImage())
                    .userId(userId)
                    .dishId(detail.getDishId())
                    .setmealId(detail.getSetmealId())
                    .dishFlavor(detail.getDishFlavor())
                    .number(detail.getNumber())
                    .amount(detail.getAmount())
                    .createTime(LocalDateTime.now())
                    .build();
            shoppingCartMapper.insert(cart);
        }
    }

    /**
     * 管理端订单搜索
     */
    public PageResult conditionSearch(OrdersPageQueryDTO dto) {
        PageHelper.startPage(dto.getPage(), dto.getPageSize());
        Page<Orders> page = (Page<Orders>) orderMapper.pageQuery(dto);
        List<OrderVO> list = new ArrayList<>();
        for (Orders orders : page.getResult()) {
            list.add(toOrderVO(orders));
        }
        return new PageResult(page.getTotal(), list);
    }

    public OrderStatisticsVO statistics() {
        OrderStatisticsVO vo = new OrderStatisticsVO();
        vo.setToBeConfirmed(orderMapper.countByStatus(Orders.TO_BE_CONFIRMED));
        vo.setConfirmed(orderMapper.countByStatus(Orders.CONFIRMED));
        vo.setDeliveryInProgress(orderMapper.countByStatus(Orders.DELIVERY_IN_PROGRESS));
        return vo;
    }

    public void confirm(OrdersConfirmDTO dto) {
        Orders update = new Orders();
        update.setId(dto.getId());
        update.setStatus(Orders.CONFIRMED);
        orderMapper.update(update);
    }

    public void rejection(OrdersRejectionDTO dto) {
        Orders orders = orderMapper.getById(dto.getId());
        if (orders == null) {
            throw new OrderBusinessException(MessageConstant.ORDER_NOT_FOUND);
        }
        Orders update = new Orders();
        update.setId(dto.getId());
        update.setStatus(Orders.CANCELLED);
        update.setRejectionReason(dto.getRejectionReason());
        update.setCancelTime(LocalDateTime.now());
        orderMapper.update(update);
    }

    public void adminCancel(OrdersCancelDTO dto) {
        Orders update = new Orders();
        update.setId(dto.getId());
        update.setStatus(Orders.CANCELLED);
        update.setCancelReason(dto.getCancelReason());
        update.setCancelTime(LocalDateTime.now());
        orderMapper.update(update);
    }

    public void delivery(Long id) {
        Orders update = new Orders();
        update.setId(id);
        update.setStatus(Orders.DELIVERY_IN_PROGRESS);
        orderMapper.update(update);
    }

    public void complete(Long id) {
        Orders update = new Orders();
        update.setId(id);
        update.setStatus(Orders.COMPLETED);
        update.setDeliveryTime(LocalDateTime.now());
        orderMapper.update(update);
    }
}
