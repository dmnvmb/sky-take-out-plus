<template>
  <div class="detail" v-if="order">
    <div class="nav">
      <button class="back" @click="$router.back()">‹</button>
      <span>订单详情</span>
      <span style="width: 30px"></span>
    </div>

    <div class="status-card">
      <div class="status">{{ statusText(order.status) }}</div>
      <div class="tip">{{ tip }}</div>
    </div>

    <div class="card">
      <div class="line"><span>订单号</span>{{ order.number }}</div>
      <div class="line"><span>下单时间</span>{{ formatTime(order.orderTime) }}</div>
      <div class="line"><span>收货人</span>{{ order.consignee }} {{ order.phone }}</div>
      <div class="line"><span>收货地址</span>{{ order.address }}</div>
      <div class="line" v-if="order.remark"><span>备注</span>{{ order.remark }}</div>
    </div>

    <div class="card">
      <div v-for="d in order.orderDetailList" :key="d.id" class="item">
        <img :src="d.image" class="pic" alt="" />
        <div class="it-main">
          <div>{{ d.name }}</div>
          <small v-if="d.dishFlavor">{{ d.dishFlavor }}</small>
        </div>
        <div class="it-right">
          <div>￥{{ Number(d.amount).toFixed(2) }}</div>
          <small>×{{ d.number }}</small>
        </div>
      </div>
      <div class="total"><span>合计</span><b>￥{{ Number(order.amount).toFixed(2) }}</b></div>
    </div>
  </div>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import { useRoute } from 'vue-router'
import { userOrderDetail } from '../../api'

const route = useRoute()
const order = ref(null)

const statusText = (s) => ({ 1: '待付款', 2: '待接单', 3: '已接单', 4: '派送中', 5: '已完成', 6: '已取消' }[s] || '未知')
const tip = computed(() => {
  const s = order.value?.status
  return {
    1: '请尽快完成支付',
    2: '等待商家接单，请耐心等待',
    3: '商家已接单，正在为您备餐',
    4: '骑手正在配送，请保持电话畅通',
    5: '订单已完成，感谢您的支持',
    6: '订单已取消'
  }[s] || ''
})

const formatTime = (arr) => {
  if (!Array.isArray(arr)) return String(arr || '').slice(0, 16).replace('T', ' ')
  const [y, m, d, h = 0, mi = 0] = arr
  return `${y}-${String(m).padStart(2, '0')}-${String(d).padStart(2, '0')} ${String(h).padStart(2, '0')}:${String(mi).padStart(2, '0')}`
}

onMounted(async () => {
  order.value = await userOrderDetail(route.params.id)
})
</script>

<style scoped>
.detail {
  min-height: 100%;
  background: #f7f8fa;
  padding-bottom: 20px;
}

.nav {
  height: 46px;
  background: #fff;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 14px;
  font-size: 16px;
  font-weight: 600;
}

.back {
  border: none;
  background: transparent;
  font-size: 24px;
  width: 30px;
  color: #333;
}

.status-card {
  background: linear-gradient(135deg, #f7a34f, #ef8f3c);
  color: #fff;
  padding: 22px 20px 26px;
}

.status {
  font-size: 20px;
  font-weight: 700;
}

.tip {
  font-size: 12px;
  opacity: 0.9;
  margin-top: 6px;
}

.card {
  background: #fff;
  border-radius: 12px;
  margin: -12px 12px 12px;
  padding: 14px;
  position: relative;
}

.card + .card {
  margin-top: 0;
}

.line {
  display: flex;
  font-size: 13px;
  color: #303133;
  margin-bottom: 10px;
  line-height: 1.6;
}

.line span:first-child {
  width: 68px;
  color: #909399;
  flex-shrink: 0;
}

.item {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 8px 0;
  border-bottom: 1px solid #f7f7f7;
}

.pic {
  width: 46px;
  height: 46px;
  border-radius: 8px;
  object-fit: cover;
}

.it-main {
  flex: 1;
  font-size: 13px;
}

.it-main small,
.it-right small {
  color: #909399;
}

.it-right {
  text-align: right;
  font-size: 13px;
}

.total {
  display: flex;
  justify-content: space-between;
  padding-top: 12px;
  font-size: 14px;
}

.total b {
  color: #ef5b3c;
  font-size: 17px;
}
</style>
