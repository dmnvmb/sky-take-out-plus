package com.sky.mapper;

import com.sky.dto.CategoryPageQueryDTO;
import com.sky.entity.Category;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface CategoryMapper {

    @Insert("insert into category (type, name, sort, status, create_time, update_time, create_user, update_user) " +
            "values (#{type}, #{name}, #{sort}, #{status}, #{createTime}, #{updateTime}, #{createUser}, #{updateUser})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    void insert(Category category);

    @Update("update category set name = #{name}, sort = #{sort}, type = #{type}, status = #{status}, " +
            "update_time = #{updateTime}, update_user = #{updateUser} where id = #{id}")
    void update(Category category);

    @Update("update category set status = #{status}, update_time = #{updateTime}, update_user = #{updateUser} where id = #{id}")
    void updateStatus(Category category);

    @Delete("delete from category where id = #{id}")
    void deleteById(Long id);

    @Select("select * from category where id = #{id}")
    Category getById(Long id);

    @Select("<script>select * from category " +
            "<where><if test='type != null'> and type = #{type} </if>" +
            "<if test='name != null and name.length() > 0'> and name like concat('%', #{name}, '%') </if></where>" +
            " order by sort asc, create_time desc</script>")
    List<Category> pageQuery(CategoryPageQueryDTO categoryPageQueryDTO);

    @Select("<script>select * from category " +
            "<where><if test='type != null'> and type = #{type} </if><if test='status != null'> and status = #{status} </if></where>" +
            " order by sort asc</script>")
    List<Category> list(@Param("type") Integer type, @Param("status") Integer status);
}
