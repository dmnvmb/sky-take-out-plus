<template>
  <div class="orders">
    <div class="header">我的订单</div>
    <div class="tabs">
      <span v-for="t in tabs" :key="t.key" class="tab" :class="{ active: tab === t.key }" @click="tab = t.key">{{ t.label }}</span>
    </div>

    <div class="list">
      <div v-for="o in filtered" :key="o.id" class="order-card">
        <div class="oc-head">
          <span class="num">订单号 {{ o.number }}</span>
          <span class="state" :class="'s' + o.status">{{ statusText(o.status) }}</span>
        </div>
        <div class="oc-body" @click="$router.push(`/u/order/${o.id}`)">
          <div class="dishes">{{ o.orderDishes }}</div>
          <div class="meta">{{ formatTime(o.orderTime) }}</div>
        </div>
        <div class="oc-foot">
          <span class="amount">￥{{ Number(o.amount).toFixed(2) }}</span>
          <div class="actions">
            <button v-if="o.status <= 2" class="ghost" @click="cancel(o)">取消订单</button>
            <button class="ghost" @click="again(o)">再来一单</button>
            <button class="primary" @click="$router.push(`/u/order/${o.id}`)">查看详情</button>
          </div>
        </div>
      </div>
      <div v-if="!filtered.length" class="empty">还没有订单，去点一份吧～</div>
    </div>
  </div>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { historyOrders, cancelUserOrder, repetitionOrder } from '../../api'

const router = useRouter()
const tab = ref('all')
const rows = ref([])
const tabs = [
  { key: 'all', label: '全部' },
  { key: 'doing', label: '进行中' },
  { key: 'done', label: '已完成' }
]

const filtered = computed(() => {
  if (tab.value === 'doing') return rows.value.filter((o) => [1, 2, 3, 4].includes(o.status))
  if (tab.value === 'done') return rows.value.filter((o) => o.status === 5)
  return rows.value
})

const statusText = (s) => ({ 1: '待付款', 2: '待接单', 3: '已接单', 4: '派送中', 5: '已完成', 6: '已取消' }[s] || '未知')

const formatTime = (arr) => {
  if (!Array.isArray(arr)) return String(arr || '').slice(0, 16).replace('T', ' ')
  const [y, m, d, h = 0, mi = 0] = arr
  return `${y}-${String(m).padStart(2, '0')}-${String(d).padStart(2, '0')} ${String(h).padStart(2, '0')}:${String(mi).padStart(2, '0')}`
}

const load = async () => {
  const data = await historyOrders({ page: 1, pageSize: 50 })
  rows.value = data.records
}

const cancel = async (o) => {
  await ElMessageBox.confirm('确定取消这笔订单吗？', '提示', { type: 'warning' })
  await cancelUserOrder(o.id)
  ElMessage.success('已取消')
  load()
}

const again = async (o) => {
  await repetitionOrder(o.id)
  ElMessage.success('已加入购物车')
  router.push('/u/menu')
}

onMounted(load)
</script>

<style scoped>
.orders {
  min-height: 100%;
  background: #f7f8fa;
  padding-bottom: 16px;
}

.header {
  background: #fff;
  padding: 14px 18px;
  font-size: 16px;
  font-weight: 600;
  text-align: center;
}

.tabs {
  display: flex;
  background: #fff;
  border-bottom: 1px solid #f0f0f0;
}

.tab {
  flex: 1;
  text-align: center;
  padding: 12px 0;
  font-size: 13px;
  color: #606266;
  position: relative;
}

.tab.active {
  color: #ef8f3c;
  font-weight: 600;
}

.tab.active::after {
  content: "";
  position: absolute;
  bottom: 0;
  left: 50%;
  transform: translateX(-50%);
  width: 24px;
  height: 3px;
  border-radius: 2px;
  background: #ef8f3c;
}

.list {
  padding: 12px;
}

.order-card {
  background: #fff;
  border-radius: 12px;
  padding: 12px 14px;
  margin-bottom: 12px;
}

.oc-head {
  display: flex;
  justify-content: space-between;
  font-size: 12px;
  color: #909399;
}

.state {
  color: #ef8f3c;
  font-weight: 600;
}

.state.s5 {
  color: #67c23a;
}

.state.s6 {
  color: #a0a3a8;
}

.oc-body {
  padding: 10px 0;
  border-bottom: 1px dashed #f0f0f0;
}

.dishes {
  font-size: 13px;
  color: #303133;
  line-height: 1.6;
}

.meta {
  font-size: 11px;
  color: #b0b3b8;
  margin-top: 6px;
}

.oc-foot {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding-top: 10px;
}

.amount {
  color: #ef5b3c;
  font-weight: 700;
}

.actions {
  display: flex;
  gap: 8px;
}

.ghost,
.primary {
  border-radius: 14px;
  font-size: 12px;
  padding: 5px 12px;
  cursor: pointer;
}

.ghost {
  border: 1px solid #dcdfe6;
  background: #fff;
  color: #606266;
}

.primary {
  border: 1px solid #ef8f3c;
  background: #ef8f3c;
  color: #fff;
}

.empty {
  text-align: center;
  color: #b0b3b8;
  font-size: 13px;
  padding: 60px 0;
}
</style>
