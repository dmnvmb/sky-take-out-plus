package com.sky.service;

import com.sky.context.BaseContext;
import com.sky.entity.AddressBook;
import com.sky.mapper.AddressBookMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class AddressBookService {

    @Autowired
    private AddressBookMapper addressBookMapper;

    public List<AddressBook> list() {
        AddressBook addressBook = new AddressBook();
        addressBook.setUserId(BaseContext.getCurrentId());
        return addressBookMapper.list(addressBook);
    }

    public AddressBook getById(Long id) {
        return addressBookMapper.getById(id);
    }

    public void save(AddressBook addressBook) {
        addressBook.setUserId(BaseContext.getCurrentId());
        addressBook.setIsDefault(0);
        addressBookMapper.insert(addressBook);
    }

    public void update(AddressBook addressBook) {
        addressBook.setUserId(BaseContext.getCurrentId());
        addressBookMapper.update(addressBook);
    }

    public void deleteById(Long id) {
        addressBookMapper.deleteById(id);
    }

    @Transactional
    public void setDefault(AddressBook addressBook) {
        Long userId = BaseContext.getCurrentId();
        addressBookMapper.updateDefaultToZero(userId);
        AddressBook update = AddressBook.builder()
                .id(addressBook.getId())
                .userId(userId)
                .isDefault(1)
                .build();
        addressBookMapper.updateDefault(update);
    }

    public AddressBook getDefault() {
        AddressBook query = AddressBook.builder()
                .userId(BaseContext.getCurrentId())
                .isDefault(1)
                .build();
        List<AddressBook> list = addressBookMapper.list(query);
        return list.isEmpty() ? null : list.get(0);
    }
}
