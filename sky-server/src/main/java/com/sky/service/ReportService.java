package com.sky.service;

import com.sky.dto.GoodsSalesDTO;
import com.sky.entity.Orders;
import com.sky.mapper.OrderMapper;
import com.sky.mapper.UserMapper;
import com.sky.vo.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
public class ReportService {

    @Autowired
    private OrderMapper orderMapper;
    @Autowired
    private UserMapper userMapper;

    /**
     * 营业额统计
     */
    public TurnoverReportVO getTurnoverStatistics(LocalDate begin, LocalDate end) {
        List<LocalDate> dateList = dateList(begin, end);
        List<Double> turnoverList = new ArrayList<>();
        for (LocalDate date : dateList) {
            Map<String, Object> map = new HashMap<>();
            map.put("begin", LocalDateTime.of(date, LocalTime.MIN));
            map.put("end", LocalDateTime.of(date, LocalTime.MAX));
            map.put("status", Orders.COMPLETED);
            Double turnover = orderMapper.sumByMap(map);
            turnoverList.add(turnover == null ? 0.0 : turnover);
        }
        return TurnoverReportVO.builder()
                .dateList(join(dateList.stream().map(LocalDate::toString).collect(Collectors.toList())))
                .turnoverList(join(turnoverList.stream().map(String::valueOf).collect(Collectors.toList())))
                .build();
    }

    /**
     * 用户统计
     */
    public UserReportVO getUserStatistics(LocalDate begin, LocalDate end) {
        List<LocalDate> dateList = dateList(begin, end);
        List<Integer> totalList = new ArrayList<>();
        List<Integer> newList = new ArrayList<>();
        for (LocalDate date : dateList) {
            Map<String, Object> endMap = new HashMap<>();
            endMap.put("end", LocalDateTime.of(date, LocalTime.MAX));
            totalList.add(userMapper.countByMap(endMap));

            Map<String, Object> newMap = new HashMap<>();
            newMap.put("begin", LocalDateTime.of(date, LocalTime.MIN));
            newMap.put("end", LocalDateTime.of(date, LocalTime.MAX));
            newList.add(userMapper.countByMap(newMap));
        }
        return UserReportVO.builder()
                .dateList(join(dateList.stream().map(LocalDate::toString).collect(Collectors.toList())))
                .totalUserList(join(totalList.stream().map(String::valueOf).collect(Collectors.toList())))
                .newUserList(join(newList.stream().map(String::valueOf).collect(Collectors.toList())))
                .build();
    }

    /**
     * 订单统计
     */
    public OrderReportVO getOrderStatistics(LocalDate begin, LocalDate end) {
        List<LocalDate> dateList = dateList(begin, end);
        List<Integer> orderCountList = new ArrayList<>();
        List<Integer> validCountList = new ArrayList<>();
        int total = 0;
        int valid = 0;
        for (LocalDate date : dateList) {
            Map<String, Object> map = new HashMap<>();
            map.put("begin", LocalDateTime.of(date, LocalTime.MIN));
            map.put("end", LocalDateTime.of(date, LocalTime.MAX));
            Integer count = orderMapper.countByMap(map);
            orderCountList.add(count);

            map.put("status", Orders.COMPLETED);
            Integer validCount = orderMapper.countByMap(map);
            validCountList.add(validCount);

            total += count;
            valid += validCount;
        }
        double rate = total == 0 ? 0.0 : (double) valid / total;
        return OrderReportVO.builder()
                .dateList(join(dateList.stream().map(LocalDate::toString).collect(Collectors.toList())))
                .orderCountList(join(orderCountList.stream().map(String::valueOf).collect(Collectors.toList())))
                .validOrderCountList(join(validCountList.stream().map(String::valueOf).collect(Collectors.toList())))
                .totalOrderCount(total)
                .validOrderCount(valid)
                .orderCompletionRate(rate)
                .build();
    }

    /**
     * 销量排名 Top10
     */
    public SalesTop10ReportVO getSalesTop10(LocalDate begin, LocalDate end) {
        List<GoodsSalesDTO> list = orderMapper.getSalesTop10(LocalDateTime.of(begin, LocalTime.MIN),
                LocalDateTime.of(end, LocalTime.MAX));
        List<String> names = list.stream().map(GoodsSalesDTO::getName).collect(Collectors.toList());
        List<String> numbers = list.stream().map(d -> String.valueOf(d.getNumber())).collect(Collectors.toList());
        return SalesTop10ReportVO.builder()
                .nameList(join(names))
                .numberList(join(numbers))
                .build();
    }

    private List<LocalDate> dateList(LocalDate begin, LocalDate end) {
        List<LocalDate> list = new ArrayList<>();
        LocalDate date = begin;
        while (!date.isAfter(end)) {
            list.add(date);
            date = date.plusDays(1);
        }
        return list;
    }

    private String join(List<String> list) {
        return String.join(",", list);
    }
}
