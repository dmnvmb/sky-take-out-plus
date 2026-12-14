<template>
  <div>
    <div class="hero">
      <div>
        <h2>今日运营</h2>
        <p>{{ today }} · 祝生意兴隆</p>
      </div>
      <div class="hero-badge">{{ shopStatus === 0 ? '已打烊' : '营业中' }}</div>
    </div>

    <div class="stat-grid">
      <div class="stat-card" v-for="item in stats" :key="item.label">
        <div class="stat-icon" :style="{ background: item.bg }">{{ item.icon }}</div>
        <div>
          <div class="stat-value">{{ item.value }}</div>
          <div class="stat-label">{{ item.label }}</div>
        </div>
      </div>
    </div>

    <div class="row">
      <div class="page-card chart-card">
        <h3 class="page-title">近 7 日营业额</h3>
        <div ref="chartRef" class="chart"></div>
      </div>
      <div class="page-card side-card">
        <h3 class="page-title">订单概览</h3>
        <div class="overview">
          <div v-for="o in orderOverview" :key="o.label" class="ov-item">
            <span class="ov-dot" :style="{ background: o.color }"></span>
            <span class="ov-label">{{ o.label }}</span>
            <strong>{{ o.value }}</strong>
          </div>
        </div>
        <h3 class="page-title" style="margin-top: 22px">菜品 / 套餐</h3>
        <div class="overview">
          <div class="ov-item"><span class="ov-label">在售菜品</span><strong>{{ dishOverview.sold }}</strong></div>
          <div class="ov-item"><span class="ov-label">停售菜品</span><strong>{{ dishOverview.discontinued }}</strong></div>
          <div class="ov-item"><span class="ov-label">在售套餐</span><strong>{{ setmealOverview.sold }}</strong></div>
          <div class="ov-item"><span class="ov-label">停售套餐</span><strong>{{ setmealOverview.discontinued }}</strong></div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { onMounted, ref, onBeforeUnmount } from 'vue'
import * as echarts from 'echarts'
import {
  getBusinessData,
  getOverviewOrders,
  getOverviewDishes,
  getOverviewSetmeals,
  getShopStatus,
  turnoverStatistics
} from '../../api'

const chartRef = ref(null)
let chart = null
const shopStatus = ref(1)
const dishOverview = ref({ sold: 0, discontinued: 0 })
const setmealOverview = ref({ sold: 0, discontinued: 0 })
const orderOverview = ref([])
const stats = ref([])

const today = new Date().toLocaleDateString('zh-CN', { year: 'numeric', month: 'long', day: 'numeric', weekday: 'long' })

const fmt = (d) => {
  const p = (n) => String(n).padStart(2, '0')
  return `${d.getFullYear()}-${p(d.getMonth() + 1)}-${p(d.getDate())}`
}

onMounted(async () => {
  const [business, orders, dishes, setmeals, status] = await Promise.all([
    getBusinessData(),
    getOverviewOrders(),
    getOverviewDishes(),
    getOverviewSetmeals(),
    getShopStatus()
  ])
  shopStatus.value = status
  dishOverview.value = dishes
  setmealOverview.value = setmeals
  stats.value = [
    { label: '今日营业额(元)', value: '￥' + Number(business.turnover || 0).toFixed(2), icon: '￥', bg: '#fff2e3' },
    { label: '有效订单', value: business.validOrderCount || 0, icon: '单', bg: '#e8f3ff' },
    { label: '订单完成率', value: (Number(business.orderCompletionRate || 0) * 100).toFixed(1) + '%', icon: '%', bg: '#e9f7ef' },
    { label: '平均客单价(元)', value: '￥' + Number(business.unitPrice || 0).toFixed(2), icon: '客', bg: '#fdeef1' },
    { label: '今日新增用户', value: business.newUsers || 0, icon: '新', bg: '#f3ecff' }
  ]
  orderOverview.value = [
    { label: '待接单', value: orders.waitingOrders, color: '#e6a23c' },
    { label: '派送中', value: orders.deliveredOrders, color: '#409eff' },
    { label: '已完成', value: orders.completedOrders, color: '#67c23a' },
    { label: '已取消', value: orders.cancelledOrders, color: '#909399' },
    { label: '全部订单', value: orders.allOrders, color: '#606266' }
  ]

  const end = new Date()
  const begin = new Date()
  begin.setDate(end.getDate() - 6)
  const turnover = await turnoverStatistics({ begin: fmt(begin), end: fmt(end) })
  const dates = (turnover.dateList || '').split(',')
  const values = (turnover.turnoverList || '').split(',').map((v) => Number(v))

  chart = echarts.init(chartRef.value)
  chart.setOption({
    grid: { left: 50, right: 20, top: 30, bottom: 30 },
    tooltip: { trigger: 'axis' },
    xAxis: { type: 'category', data: dates.map((d) => d.slice(5)), axisLine: { lineStyle: { color: '#ddd' } } },
    yAxis: { type: 'value', splitLine: { lineStyle: { color: '#f0f0f0' } } },
    series: [
      {
        type: 'line',
        smooth: true,
        symbolSize: 7,
        data: values,
        itemStyle: { color: '#ef8f3c' },
        areaStyle: {
          color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
            { offset: 0, color: 'rgba(239,143,60,0.35)' },
            { offset: 1, color: 'rgba(239,143,60,0.02)' }
          ])
        }
      }
    ]
  })
})

onBeforeUnmount(() => chart && chart.dispose())
</script>

<style scoped>
.hero {
  background: linear-gradient(120deg, #3a2a1a, #7a5233);
  color: #fff;
  border-radius: 12px;
  padding: 22px 26px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 18px;
}

.hero h2 {
  margin: 0 0 6px;
  font-size: 22px;
}

.hero p {
  margin: 0;
  color: rgba(255, 255, 255, 0.7);
  font-size: 13px;
}

.hero-badge {
  background: rgba(255, 255, 255, 0.16);
  padding: 6px 16px;
  border-radius: 20px;
  font-size: 13px;
}

.stat-grid {
  display: grid;
  grid-template-columns: repeat(5, 1fr);
  gap: 14px;
  margin-bottom: 18px;
}

.stat-card {
  background: #fff;
  border-radius: 12px;
  padding: 18px;
  display: flex;
  align-items: center;
  gap: 14px;
  box-shadow: 0 1px 4px rgba(0, 0, 0, 0.04);
}

.stat-icon {
  width: 44px;
  height: 44px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: 700;
  color: #8a5a2b;
}

.stat-value {
  font-size: 20px;
  font-weight: 700;
}

.stat-label {
  font-size: 12px;
  color: #909399;
  margin-top: 2px;
}

.row {
  display: grid;
  grid-template-columns: 1.6fr 1fr;
  gap: 16px;
}

.chart {
  height: 300px;
}

.overview {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.ov-item {
  display: flex;
  align-items: center;
  font-size: 14px;
}

.ov-dot {
  width: 8px;
  height: 8px;
  border-radius: 4px;
  margin-right: 8px;
}

.ov-label {
  flex: 1;
  color: #606266;
}
</style>
