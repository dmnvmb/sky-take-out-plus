<template>
  <div class="page-card shop-page">
    <div class="shop-card" :class="{ closed: status === 0 }">
      <div class="icon">{{ status === 0 ? '🌙' : '🍜' }}</div>
      <h2>{{ status === 0 ? '店铺已打烊' : '店铺营业中' }}</h2>
      <p>{{ status === 0 ? '顾客暂时无法下单，可随时恢复营业' : '顾客可以正常浏览菜单并下单' }}</p>
      <el-switch
        v-model="status"
        :active-value="1"
        :inactive-value="0"
        size="large"
        style="--el-switch-on-color: #67c23a"
        @change="change"
      />
      <div class="hint">用户端点餐页会同步显示当前营业状态</div>
    </div>
  </div>
</template>

<script setup>
import { onMounted, ref } from 'vue'
import { ElMessage } from 'element-plus'
import { getShopStatus, setShopStatus } from '../../api'

const status = ref(1)

onMounted(async () => {
  status.value = await getShopStatus()
})

const change = async (val) => {
  try {
    await setShopStatus(val)
    ElMessage.success(val === 1 ? '已开始营业' : '已打烊')
  } catch (e) {
    status.value = val === 1 ? 0 : 1
  }
}
</script>

<style scoped>
.shop-page {
  display: flex;
  justify-content: center;
  padding: 40px 20px;
}

.shop-card {
  width: 420px;
  text-align: center;
  padding: 42px 30px;
  border-radius: 16px;
  background: linear-gradient(160deg, #fff7ec, #ffe9d2);
  border: 1px solid #ffe2c2;
}

.shop-card.closed {
  background: linear-gradient(160deg, #f4f5f7, #e6e8eb);
  border-color: #e0e2e6;
}

.icon {
  font-size: 48px;
}

.shop-card h2 {
  margin: 14px 0 8px;
  color: #3a2a1a;
}

.shop-card p {
  color: #8a7a68;
  font-size: 14px;
  margin: 0 0 22px;
}

.hint {
  margin-top: 22px;
  font-size: 12px;
  color: #a09a92;
}
</style>
