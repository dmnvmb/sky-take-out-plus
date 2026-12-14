<template>
  <div class="checkout">
    <div class="nav">
      <button class="back" @click="$router.back()">‹</button>
      <span>确认订单</span>
      <span style="width: 30px"></span>
    </div>

    <div class="card address" @click="$router.push('/u/address')">
      <template v-if="address">
        <div class="addr-main">
          <div class="addr-name">{{ address.consignee }} <span>{{ address.phone }}</span></div>
          <div class="addr-detail">{{ address.provinceName }}{{ address.cityName }}{{ address.districtName }}{{ address.detail }}</div>
        </div>
        <span class="arrow">›</span>
      </template>
      <template v-else>
        <div class="addr-empty">请选择收货地址</div>
        <span class="arrow">›</span>
      </template>
    </div>

    <div class="card">
      <div class="card-title">商品清单</div>
      <div v-for="c in cart" :key="c.id" class="item">
        <img :src="c.image" class="pic" alt="" />
        <div class="it-main">
          <div>{{ c.name }}</div>
          <small v-if="c.dishFlavor">{{ c.dishFlavor }}</small>
        </div>
        <div class="it-right">
          <div>￥{{ Number(c.amount).toFixed(2) }}</div>
          <small>×{{ c.number }}</small>
        </div>
      </div>
      <div class="fee-line"><span>打包费</span><span>￥2.00</span></div>
      <div class="total-line"><span>合计</span><span class="total">￥{{ total.toFixed(2) }}</span></div>
    </div>

    <div class="card">
      <div class="card-title">备注</div>
      <el-input v-model="remark" type="textarea" :rows="2" maxlength="100" placeholder="口味、偏好等要求" />
      <div class="row">
        <span>餐具数量</span>
        <el-input-number v-model="tablewareNumber" :min="0" :max="10" size="small" />
      </div>
    </div>

    <div class="footer">
      <div class="sum">待支付 <b>￥{{ total.toFixed(2) }}</b></div>
      <button class="pay" :disabled="loading" @click="submit">{{ loading ? '提交中...' : '提交订单' }}</button>
    </div>

    <div v-if="success" class="mask">
      <div class="success-card">
        <div class="ok">✓</div>
        <h3>下单成功</h3>
        <p>订单号：{{ orderNumber }}</p>
        <p class="gray">商家接单后会尽快为您配送</p>
        <el-button type="primary" @click="$router.replace('/u/orders')">查看订单</el-button>
        <el-button @click="$router.replace('/u/menu')">继续点餐</el-button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import { ElMessage } from 'element-plus'
import { addressGetDefault, cartList, submitOrder, payOrder } from '../../api'

const address = ref(null)
const cart = ref([])
const remark = ref('')
const tablewareNumber = ref(2)
const loading = ref(false)
const success = ref(false)
const orderNumber = ref('')

const total = computed(() => cart.value.reduce((s, c) => s + Number(c.amount) * c.number, 0) + 2)

const nowPlus = (minutes) => {
  const d = new Date(Date.now() + minutes * 60000)
  const p = (n) => String(n).padStart(2, '0')
  return `${d.getFullYear()}-${p(d.getMonth() + 1)}-${p(d.getDate())} ${p(d.getHours())}:${p(d.getMinutes())}:00`
}

const submit = async () => {
  if (!address.value) return ElMessage.warning('请先选择收货地址')
  if (!cart.value.length) return ElMessage.warning('购物车为空')
  loading.value = true
  try {
    const data = await submitOrder({
      addressBookId: address.value.id,
      payMethod: 1,
      remark: remark.value,
      estimatedDeliveryTime: nowPlus(40),
      deliveryStatus: 1,
      tablewareNumber: tablewareNumber.value,
      tablewareStatus: 1,
      packAmount: 2,
      amount: total.value
    })
    orderNumber.value = data.orderNumber
    await payOrder({ orderNumber: data.orderNumber, payMethod: 1 })
    success.value = true
  } finally {
    loading.value = false
  }
}

onMounted(async () => {
  address.value = await addressGetDefault()
  cart.value = await cartList()
})
</script>

<style scoped>
.checkout {
  min-height: 100%;
  background: #f7f8fa;
  padding-bottom: 80px;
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
  line-height: 1;
  width: 30px;
  color: #333;
}

.card {
  background: #fff;
  border-radius: 12px;
  margin: 12px;
  padding: 14px;
}

.address {
  display: flex;
  align-items: center;
  gap: 10px;
}

.addr-main {
  flex: 1;
}

.addr-name {
  font-size: 15px;
  font-weight: 600;
}

.addr-name span {
  font-size: 12px;
  color: #909399;
  font-weight: 400;
  margin-left: 8px;
}

.addr-detail {
  font-size: 12px;
  color: #606266;
  margin-top: 6px;
  line-height: 1.6;
}

.addr-empty {
  flex: 1;
  color: #ef8f3c;
  font-size: 14px;
}

.arrow {
  color: #c0c4cc;
  font-size: 20px;
}

.card-title {
  font-size: 14px;
  font-weight: 600;
  margin-bottom: 10px;
}

.item {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 8px 0;
}

.pic {
  width: 48px;
  height: 48px;
  border-radius: 8px;
  object-fit: cover;
}

.it-main {
  flex: 1;
  font-size: 13px;
}

.it-main small {
  color: #909399;
}

.it-right {
  text-align: right;
  font-size: 13px;
}

.it-right small {
  color: #909399;
}

.fee-line,
.total-line {
  display: flex;
  justify-content: space-between;
  font-size: 13px;
  color: #606266;
  padding-top: 10px;
}

.total-line {
  border-top: 1px dashed #eee;
  margin-top: 10px;
  font-size: 14px;
}

.total {
  color: #ef5b3c;
  font-weight: 700;
  font-size: 17px;
}

.row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-top: 12px;
  font-size: 13px;
  color: #606266;
}

.footer {
  position: sticky;
  bottom: 0;
  left: 0;
  right: 0;
  height: 62px;
  background: #fff;
  border-top: 1px solid #eee;
  display: flex;
  align-items: center;
  padding-left: 18px;
}

.sum {
  flex: 1;
  font-size: 13px;
  color: #606266;
}

.sum b {
  color: #ef5b3c;
  font-size: 18px;
}

.pay {
  width: 130px;
  height: 100%;
  border: none;
  background: #ef8f3c;
  color: #fff;
  font-size: 16px;
  font-weight: 600;
}

.mask {
  position: absolute;
  inset: 0;
  background: rgba(0, 0, 0, 0.45);
  display: flex;
  align-items: center;
  justify-content: center;
}

.success-card {
  width: 300px;
  background: #fff;
  border-radius: 16px;
  padding: 26px 22px;
  text-align: center;
}

.ok {
  width: 54px;
  height: 54px;
  margin: 0 auto 12px;
  border-radius: 27px;
  background: #67c23a;
  color: #fff;
  font-size: 30px;
  line-height: 54px;
}

.success-card h3 {
  margin: 0 0 8px;
}

.success-card p {
  margin: 4px 0;
  font-size: 13px;
}

.gray {
  color: #909399;
  margin-bottom: 16px !important;
}
</style>
