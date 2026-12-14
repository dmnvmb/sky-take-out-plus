package com.sky.mapper;

import com.sky.dto.GoodsSalesDTO;
import com.sky.dto.OrdersPageQueryDTO;
import com.sky.entity.Orders;
import org.apache.ibatis.annotations.*;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

@Mapper
public interface OrderMapper {

    @Insert("insert into orders (number, status, user_id, address_book_id, order_time, checkout_time, pay_method, pay_status, " +
            "amount, remark, phone, address, consignee, estimated_delivery_time, delivery_status, pack_amount, tableware_number, tableware_status) " +
            "values (#{number}, #{status}, #{userId}, #{addressBookId}, #{orderTime}, #{checkoutTime}, #{payMethod}, #{payStatus}, " +
            "#{amount}, #{remark}, #{phone}, #{address}, #{consignee}, #{estimatedDeliveryTime}, #{deliveryStatus}, #{packAmount}, #{tablewareNumber}, #{tablewareStatus})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    void insert(Orders orders);

    /**
     * 通用更新，只更新非空字段
     */
    void update(Orders orders);

    Orders getByNumber(String number);

    Orders getById(Long id);

    List<Orders> pageQuery(OrdersPageQueryDTO dto);

    /**
     * 根据条件统计订单金额
     */
    Double sumByMap(Map<String, Object> map);

    /**
     * 根据条件统计订单数量
     */
    Integer countByMap(Map<String, Object> map);

    /**
     * 销量排名 top10
     */
    List<GoodsSalesDTO> getSalesTop10(@Param("begin") LocalDateTime begin, @Param("end") LocalDateTime end);

    /**
     * 统计指定状态订单数
     */
    @Select("select count(*) from orders where status = #{status}")
    Integer countByStatus(Integer status);

    @Select("select count(*) from orders")
    Integer countAll();
}
