package com.sky.mapper;

import com.sky.entity.OrderDetail;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface OrderDetailMapper {

    @Insert("<script>insert into order_detail (name, image, order_id, dish_id, setmeal_id, dish_flavor, number, amount) values " +
            "<foreach collection='list' item='d' separator=','>(#{d.name}, #{d.image}, #{d.orderId}, #{d.dishId}, #{d.setmealId}, #{d.dishFlavor}, #{d.number}, #{d.amount})</foreach></script>")
    void insertBatch(List<OrderDetail> list);

    @Select("select * from order_detail where order_id = #{orderId}")
    List<OrderDetail> getByOrderId(Long orderId);
}
