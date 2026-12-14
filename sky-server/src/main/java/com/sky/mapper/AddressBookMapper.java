package com.sky.mapper;

import com.sky.entity.AddressBook;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface AddressBookMapper {

    @Select("<script>select * from address_book " +
            "<where><if test='userId != null'> and user_id = #{userId}</if>" +
            "<if test='isDefault != null'> and is_default = #{isDefault}</if></where>" +
            " order by is_default desc, id desc</script>")
    List<AddressBook> list(AddressBook addressBook);

    @Select("select * from address_book where id = #{id}")
    AddressBook getById(Long id);

    @Insert("insert into address_book (user_id, consignee, sex, phone, province_code, province_name, city_code, city_name, " +
            "district_code, district_name, detail, label, is_default) values (#{userId}, #{consignee}, #{sex}, #{phone}, " +
            "#{provinceCode}, #{provinceName}, #{cityCode}, #{cityName}, #{districtCode}, #{districtName}, #{detail}, #{label}, #{isDefault})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    void insert(AddressBook addressBook);

    @Update("update address_book set consignee = #{consignee}, sex = #{sex}, phone = #{phone}, province_code = #{provinceCode}, " +
            "province_name = #{provinceName}, city_code = #{cityCode}, city_name = #{cityName}, district_code = #{districtCode}, " +
            "district_name = #{districtName}, detail = #{detail}, label = #{label}, is_default = #{isDefault} where id = #{id}")
    void update(AddressBook addressBook);

    @Update("update address_book set is_default = #{isDefault} where id = #{id} and user_id = #{userId}")
    void updateDefault(AddressBook addressBook);

    @Update("update address_book set is_default = 0 where user_id = #{userId}")
    void updateDefaultToZero(Long userId);

    @Delete("delete from address_book where id = #{id}")
    void deleteById(Long id);
}
