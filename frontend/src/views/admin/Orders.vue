<template>
  <div class="page-card">
    <div class="tabs-head">
      <el-tabs v-model="activeTab" @tab-change="load">
        <el-tab-pane v-for="t in tabs" :key="t.name" :label="t.label" :name="t.name" />
      </el-tabs>
      <div class="stat-row">
        <span>待接单 <b>{{ counts.toBeConfirmed || 0 }}</b></span>
        <span>已接单 <b>{{ counts.confirmed || 0 }}</b></span>
        <span>派送中 <b>{{ counts.deliveryInProgress || 0 }}</b></span>
      </div>
    </div>

    <div class="toolbar">
      <el-input v-model="query.number" placeholder="订单号" clearable style="width: 190px" />
      <el-input v-model="query.phone" placeholder="手机号" clearable style="width: 170px" />
      <el-button type="primary" @click="search">查询</el-button>
      <el-button @click="reset">重置</el-button>
    </div>

    <el-table :data="rows" stripe>
      <el-table-column prop="number" label="订单号" width="170" />
      <el-table-column label="订单菜品" min-width="230">
        <template #default="{ row }">
          <span class="dishes">{{ row.orderDishes }}</span>
        </template>
      </el-table-column>
      <el-table-column label="金额" width="100">
        <template #default="{ row }">￥{{ Number(row.amount).toFixed(2) }}</template>
      </el-table-column>
      <el-table-column prop="consignee" label="收货人" width="100" />
      <el-table-column prop="phone" label="手机号" width="130" />
      <el-table-column label="下单时间" width="170">
        <template #default="{ row }">{{ formatTime(row.orderTime) }}</template>
      </el-table-column>
      <el-table-column label="状态" width="100">
        <template #default="{ row }">
          <el-tag :type="statusType(row.status)" effect="light">{{ statusText(row.status) }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作" width="250" fixed="right">
        <template #default="{ row }">
          <el-button link type="primary" @click="showDetail(row)">查看</el-button>
          <el-button v-if="row.status === 2" link type="success" @click="confirm(row)">接单</el-button>
          <el-button v-if="row.status === 2" link type="danger" @click="reject(row)">拒单</el-button>
          <el-button v-if="row.status === 3" link type="primary" @click="delivery(row)">派送</el-button>
          <el-button v-if="row.status === 4" link type="success" @click="complete(row)">完成</el-button>
          <el-button v-if="[2, 3, 4].includes(row.status)" link type="danger" @click="adminCancel(row)">取消</el-button>
        </template>
      </el-table-column>
    </el-table>

    <div class="pager">
      <el-pagination
        v-model:current-page="query.page"
        v-model:page-size="query.pageSize"
        :total="total"
        layout="total, prev, pager, next"
        @current-change="load"
      />
    </div>

    <el-drawer v-model="drawer" title="订单详情" size="440px">
      <template v-if="detail">
        <div class="detail-head">
          <div>订单号：{{ detail.number }}</div>
          <el-tag :type="statusType(detail.status)">{{ statusText(detail.status) }}</el-tag>
        </div>
        <el-divider />
        <div class="detail-line"><span>收货人</span>{{ detail.consignee }} {{ detail.phone }}</div>
        <div class="detail-line"><span>地址</span>{{ detail.address }}</div>
        <div class="detail-line"><span>下单时间</span>{{ formatTime(detail.orderTime) }}</div>
        <div class="detail-line"><span>备注</span>{{ detail.remark || '无' }}</div>
        <el-divider />
        <div v-for="d in detail.orderDetailList" :key="d.id" class="item">
          <img :src="d.image" alt="" />
          <div class="item-main">
            <div>{{ d.name }}</div>
            <small>{{ d.dishFlavor || '' }}</small>
          </div>
          <div class="item-right">
            <div>￥{{ Number(d.amount).toFixed(2) }}</div>
            <small>×{{ d.number }}</small>
          </div>
        </div>
        <el-divider />
        <div class="detail-line total"><span>合计</span>￥{{ Number(detail.amount).toFixed(2) }}</div>
      </template>
    </el-drawer>
  </div>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  pageOrders,
  orderStatistics,
  orderDetail,
  confirmOrder,
  rejectOrder,
  cancelOrder,
  deliveryOrder,
  completeOrder
} from '../../api'

const tabs = [
  { name: 'all', label: '全部订单' },
  { name: '2', label: '待接单' },
  { name: '3', label: '已接单' },
  { name: '4', label: '派送中' },
  { name: '5', label: '已完成' },
  { name: '6', label: '已取消' }
]

const activeTab = ref('all')
const rows = ref([])
const total = ref(0)
const counts = ref({})
const drawer = ref(false)
const detail = ref(null)
const query = reactive({ page: 1, pageSize: 10, number: '', phone: '' })

const statusText = (s) => ({ 1: '待付款', 2: '待接单', 3: '已接单', 4: '派送中', 5: '已完成', 6: '已取消' }[s] || '未知')
const statusType = (s) => ({ 1: 'info', 2: 'warning', 3: 'primary', 4: 'primary', 5: 'success', 6: 'info' }[s] || 'info')

const formatTime = (arr) => {
  if (!arr) return ''
  if (Array.isArray(arr)) {
    const [y, m, d, h = 0, mi = 0] = arr
    return `${y}-${String(m).padStart(2, '0')}-${String(d).padStart(2, '0')} ${String(h).padStart(2, '0')}:${String(mi).padStart(2, '0')}`
  }
  return String(arr).replace('T', ' ').slice(0, 16)
}

const load = async () => {
  const params = { page: query.page, pageSize: query.pageSize }
  if (query.number) params.number = query.number
  if (query.phone) params.phone = query.phone
  if (activeTab.value !== 'all') params.status = Number(activeTab.value)
  const data = await pageOrders(params)
  rows.value = data.records
  total.value = data.total
  counts.value = await orderStatistics()
}

const search = () => {
  query.page = 1
  load()
}

const reset = () => {
  query.number = ''
  query.phone = ''
  query.page = 1
  load()
}

const showDetail = async (row) => {
  detail.value = await orderDetail(row.id)
  drawer.value = true
}

const refresh = () => load()

const confirm = async (row) => {
  await confirmOrder({ id: row.id })
  ElMessage.success('已接单')
  refresh()
}

const reject = async (row) => {
  const { value } = await ElMessageBox.prompt('请输入拒单原因', '拒单', { inputValue: '菜品已售罄' })
  await rejectOrder({ id: row.id, rejectionReason: value })
  ElMessage.success('已拒单')
  refresh()
}

const adminCancel = async (row) => {
  const { value } = await ElMessageBox.prompt('请输入取消原因', '取消订单', { inputValue: '顾客要求取消' })
  await cancelOrder({ id: row.id, cancelReason: value })
  ElMessage.success('已取消')
  refresh()
}

const delivery = async (row) => {
  await deliveryOrder(row.id)
  ElMessage.success('已开始派送')
  refresh()
}

const complete = async (row) => {
  await completeOrder(row.id)
  ElMessage.success('订单已完成')
  refresh()
}

onMounted(load)
</script>

<style scoped>
.tabs-head {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
}

.stat-row {
  display: flex;
  gap: 18px;
  font-size: 13px;
  color: #606266;
  padding-top: 6px;
}

.stat-row b {
  color: #ef8f3c;
  font-size: 15px;
}

.dishes {
  color: #606266;
  font-size: 13px;
}

.detail-head {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.detail-line {
  display: flex;
  gap: 12px;
  font-size: 13px;
  color: #303133;
  margin-bottom: 10px;
}

.detail-line span:first-child {
  color: #909399;
  width: 62px;
  flex-shrink: 0;
}

.detail-line.total {
  font-size: 16px;
  font-weight: 700;
}

.item {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 8px 0;
}

.item img {
  width: 46px;
  height: 46px;
  border-radius: 8px;
  object-fit: cover;
  background: #f5f5f5;
}

.item-main {
  flex: 1;
  font-size: 14px;
}

.item-main small,
.item-right small {
  color: #909399;
}

.item-right {
  text-align: right;
  font-size: 14px;
}
</style>
