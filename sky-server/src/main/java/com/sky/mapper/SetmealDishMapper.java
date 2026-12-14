package com.sky.mapper;

import com.sky.entity.SetmealDish;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface SetmealDishMapper {

    @Insert("<script>insert into setmeal_dish (setmeal_id, dish_id, name, price, copies) values " +
            "<foreach collection='list' item='s' separator=','>(#{s.setmealId}, #{s.dishId}, #{s.name}, #{s.price}, #{s.copies})</foreach></script>")
    void insertBatch(List<SetmealDish> list);

    @Delete("delete from setmeal_dish where setmeal_id = #{setmealId}")
    void deleteBySetmealId(Long setmealId);

    @Select("select * from setmeal_dish where setmeal_id = #{setmealId}")
    List<SetmealDish> getBySetmealId(Long setmealId);

    /**
     * 查询菜品被多少个套餐引用
     */
    @Select("<script>select distinct setmeal_id from setmeal_dish where dish_id in " +
            "<foreach collection='dishIds' item='id' open='(' separator=',' close=')'>#{id}</foreach></script>")
    List<Long> getSetmealIdsByDishIds(@Param("dishIds") List<Long> dishIds);

    /**
     * 统计套餐里未启售的菜品数量
     */
    @Select("select count(*) from setmeal_dish sd left join dish d on sd.dish_id = d.id " +
            "where sd.setmeal_id = #{setmealId} and d.status = 0")
    Integer countDisabledDish(Long setmealId);
}
