package com.sky.mapper;

import com.sky.dto.SetmealPageQueryDTO;
import com.sky.entity.Setmeal;
import com.sky.vo.SetmealVO;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface SetmealMapper {

    @Insert("insert into setmeal (category_id, name, price, status, description, image, create_time, update_time, create_user, update_user) " +
            "values (#{categoryId}, #{name}, #{price}, #{status}, #{description}, #{image}, #{createTime}, #{updateTime}, #{createUser}, #{updateUser})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    void insert(Setmeal setmeal);

    @Update("update setmeal set category_id = #{categoryId}, name = #{name}, price = #{price}, status = #{status}, " +
            "description = #{description}, image = #{image}, update_time = #{updateTime}, update_user = #{updateUser} where id = #{id}")
    void update(Setmeal setmeal);

    @Update("update setmeal set status = #{status}, update_time = #{updateTime}, update_user = #{updateUser} where id = #{id}")
    void updateStatus(Setmeal setmeal);

    @Delete("delete from setmeal where id = #{id}")
    void deleteById(Long id);

    @Delete("<script>delete from setmeal where id in " +
            "<foreach collection='ids' item='id' open='(' separator=',' close=')'>#{id}</foreach></script>")
    void deleteByIds(@Param("ids") List<Long> ids);

    @Select("select * from setmeal where id = #{id}")
    Setmeal getById(Long id);

    @Select("select count(*) from setmeal where category_id = #{categoryId}")
    Integer countByCategoryId(Long categoryId);

    @Select("<script>select * from setmeal " +
            "<where><if test='status != null'> and status = #{status} </if>" +
            "<if test='categoryId != null'> and category_id = #{categoryId} </if></where>" +
            " order by create_time desc</script>")
    List<Setmeal> list(@Param("status") Integer status, @Param("categoryId") Long categoryId);

    @Select("<script>select s.*, c.name as categoryName from setmeal s left join category c on s.category_id = c.id " +
            "<where><if test='name != null and name.length() > 0'> and s.name like concat('%', #{name}, '%') </if>" +
            "<if test='categoryId != null'> and s.category_id = #{categoryId} </if>" +
            "<if test='status != null'> and s.status = #{status} </if></where>" +
            " order by s.create_time desc</script>")
    List<SetmealVO> pageQuery(SetmealPageQueryDTO setmealPageQueryDTO);

    @Select("select count(*) from setmeal where status = #{status}")
    Integer countByStatus(Integer status);
}
