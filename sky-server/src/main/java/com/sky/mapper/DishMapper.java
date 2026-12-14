package com.sky.mapper;

import com.sky.dto.DishPageQueryDTO;
import com.sky.entity.Dish;
import com.sky.vo.DishVO;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface DishMapper {

    @Insert("insert into dish (name, category_id, price, image, description, status, create_time, update_time, create_user, update_user) " +
            "values (#{name}, #{categoryId}, #{price}, #{image}, #{description}, #{status}, #{createTime}, #{updateTime}, #{createUser}, #{updateUser})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    void insert(Dish dish);

    @Update("update dish set name = #{name}, category_id = #{categoryId}, price = #{price}, image = #{image}, " +
            "description = #{description}, status = #{status}, update_time = #{updateTime}, update_user = #{updateUser} where id = #{id}")
    void update(Dish dish);

    @Update("update dish set status = #{status}, update_time = #{updateTime}, update_user = #{updateUser} where id = #{id}")
    void updateStatus(Dish dish);

    @Delete("delete from dish where id = #{id}")
    void deleteById(Long id);

    @Delete("<script>delete from dish where id in " +
            "<foreach collection='ids' item='id' open='(' separator=',' close=')'>#{id}</foreach></script>")
    void deleteByIds(@Param("ids") List<Long> ids);

    @Select("select * from dish where id = #{id}")
    Dish getById(Long id);

    @Select("<script>select count(*) from dish where category_id = #{categoryId}</script>")
    Integer countByCategoryId(Long categoryId);

    @Select("<script>select * from dish " +
            "<where><if test='status != null'> and status = #{status} </if>" +
            "<if test='categoryId != null'> and category_id = #{categoryId} </if></where>" +
            " order by create_time desc</script>")
    List<Dish> list(@Param("status") Integer status, @Param("categoryId") Long categoryId);

    @Select("<script>select d.*, c.name as categoryName from dish d left join category c on d.category_id = c.id " +
            "<where><if test='name != null and name.length() > 0'> and d.name like concat('%', #{name}, '%') </if>" +
            "<if test='categoryId != null'> and d.category_id = #{categoryId} </if>" +
            "<if test='status != null'> and d.status = #{status} </if></where>" +
            " order by d.create_time desc</script>")
    List<DishVO> pageQuery(DishPageQueryDTO dishPageQueryDTO);

    @Select("select count(*) from dish where status = #{status}")
    Integer countByStatus(Integer status);
}
