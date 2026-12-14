package com.sky.mapper;

import com.sky.entity.DishFlavor;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface DishFlavorMapper {

    @Insert("<script>insert into dish_flavor (dish_id, name, value) values " +
            "<foreach collection='flavors' item='f' separator=','>(#{f.dishId}, #{f.name}, #{f.value})</foreach></script>")
    void insertBatch(@Param("flavors") List<DishFlavor> flavors);

    @Delete("delete from dish_flavor where dish_id = #{dishId}")
    void deleteByDishId(Long dishId);

    @Select("select * from dish_flavor where dish_id = #{dishId}")
    List<DishFlavor> getByDishId(Long dishId);

    @Select("<script>select * from dish_flavor where dish_id in " +
            "<foreach collection='ids' item='id' open='(' separator=',' close=')'>#{id}</foreach></script>")
    List<DishFlavor> getByDishIds(@Param("ids") List<Long> ids);
}
