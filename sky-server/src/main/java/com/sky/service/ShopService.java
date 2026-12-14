package com.sky.service;

import org.springframework.stereotype.Service;

/**
 * 店铺营业状态。课程原版用 Redis 存储，这里改用内存保存，重启后恢复为营业中。
 */
@Service
public class ShopService {

    private volatile Integer status = 1;

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }
}
