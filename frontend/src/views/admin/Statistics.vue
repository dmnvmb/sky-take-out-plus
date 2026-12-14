<template>
  <div>
    <div class="page-card">
      <div class="toolbar" style="margin-bottom: 0">
        <span class="label">统计区间</span>
        <el-date-picker v-model="range" type="daterange" value-format="YYYY-MM-DD" start-placeholder="开始日期" end-placeholder="结束日期" />
        <el-button type="primary" @click="load">查询</el-button>
        <div style="flex: 1"></div>
        <span class="summary" v-if="orderReport">
          区间订单 <b>{{ orderReport.totalOrderCount || 0 }}</b> 单，
          有效 <b>{{ orderReport.validOrderCount || 0 }}</b> 单，
          完成率 <b>{{ ((orderReport.orderCompletionRate || 0) * 100).toFixed(1) }}%</b>
        </span>
      </div>
    </div>

    <div class="grid">
      <div class="page-card">
        <h3 class="page-title">营业额趋势</h3>
        <div ref="turnoverRef" class="chart"></div>
      </div>
      <div class="page-card">
        <h3 class="page-title">订单量趋势</h3>
        <div ref="orderRef" class="chart"></div>
      </div>
      <div class="page-card">
        <h3 class="page-title">用户增长</h3>
        <div ref="userRef" class="chart"></div>
      </div>
      <div class="page-card">
        <h3 class="page-title">销量 Top10</h3>
        <div ref="topRef" class="chart"></div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { onBeforeUnmount, onMounted, ref } from 'vue'
import * as echarts from 'echarts'
import { turnoverStatistics, ordersStatistics, userStatistics, top10Report } from '../../api'

const turnoverRef = ref(null)
const orderRef = ref(null)
const userRef = ref(null)
const topRef = ref(null)
const orderReport = ref(null)
let charts = []

const pad = (n) => String(n).padStart(2, '0')
const fmt = (d) => `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())}`
const end = new Date()
const begin = new Date()
begin.setDate(end.getDate() - 6)
const range = ref([fmt(begin), fmt(end)])

const lineOption = (dates, series, color, name) => ({
  grid: { left: 52, right: 18, top: 24, bottom: 28 },
  tooltip: { trigger: 'axis' },
  xAxis: { type: 'category', data: dates, axisLine: { lineStyle: { color: '#e5e5e5' } } },
  yAxis: { type: 'value', splitLine: { lineStyle: { color: '#f2f2f2' } } },
  series: [
    {
      name,
      type: 'line',
      smooth: true,
      data: series,
      itemStyle: { color },
      areaStyle: { opacity: 0.12, color }
    }
  ]
})

const load = async () => {
  const [beginDate, endDate] = range.value || []
  if (!beginDate) return
  const params = { begin: beginDate, end: endDate }
  const [turnover, orders, users, top] = await Promise.all([
    turnoverStatistics(params),
    ordersStatistics(params),
    userStatistics(params),
    top10Report(params)
  ])
  orderReport.value = orders

  const dates = (turnover.dateList || '').split(',').map((d) => d.slice(5))
  const turnoverData = (turnover.turnoverList || '').split(',').map(Number)
  const orderCount = (orders.orderCountList || '').split(',').map(Number)
  const validCount = (orders.validOrderCountList || '').split(',').map(Number)
  const totalUsers = (users.totalUserList || '').split(',').map(Number)
  const newUsers = (users.newUserList || '').split(',').map(Number)

  charts.forEach((c) => c.dispose())
  charts = []
  const c1 = echarts.init(turnoverRef.value)
  c1.setOption(lineOption(dates, turnoverData, '#ef8f3c', '营业额'))
  const c2 = echarts.init(orderRef.value)
  c2.setOption({
    ...lineOption(dates, orderCount, '#409eff', '订单量'),
    series: [
      { name: '订单量', type: 'line', smooth: true, data: orderCount, itemStyle: { color: '#409eff' } },
      { name: '有效订单', type: 'line', smooth: true, data: validCount, itemStyle: { color: '#67c23a' } }
    ],
    legend: { top: 0, right: 10 }
  })
  const c3 = echarts.init(userRef.value)
  c3.setOption({
    ...lineOption(dates, totalUsers, '#9b59b6', '累计用户'),
    series: [
      { name: '累计用户', type: 'line', smooth: true, data: totalUsers, itemStyle: { color: '#9b59b6' } },
      { name: '新增用户', type: 'bar', data: newUsers, itemStyle: { color: '#d8b4e2' }, barWidth: 12 }
    ],
    legend: { top: 0, right: 10 }
  })
  const c4 = echarts.init(topRef.value)
  const names = (top.nameList || '').split(',').filter(Boolean)
  const numbers = (top.numberList || '').split(',').filter(Boolean).map(Number)
  c4.setOption({
    grid: { left: 90, right: 30, top: 20, bottom: 20 },
    tooltip: { trigger: 'axis' },
    xAxis: { type: 'value', splitLine: { lineStyle: { color: '#f2f2f2' } } },
    yAxis: { type: 'category', data: names.reverse(), axisLine: { show: false }, axisTick: { show: false } },
    series: [{ type: 'bar', data: numbers.reverse(), barWidth: 14, itemStyle: { color: '#ef8f3c', borderRadius: [0, 7, 7, 0] } }]
  })
  charts = [c1, c2, c3, c4]
}

onMounted(load)
onBeforeUnmount(() => charts.forEach((c) => c.dispose()))
</script>

<style scoped>
.label {
  font-size: 14px;
  color: #606266;
}

.summary {
  font-size: 13px;
  color: #606266;
}

.summary b {
  color: #ef8f3c;
}

.grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 16px;
  margin-top: 16px;
}

.chart {
  height: 260px;
}
</style>
