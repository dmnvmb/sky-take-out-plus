<template>
  <div class="mine">
    <div class="profile">
      <div class="avatar">张</div>
      <div class="info">
        <div class="name">张小雅</div>
        <div class="phone">138****0000</div>
      </div>
    </div>

    <div class="panel">
      <div class="row" @click="$router.push('/u/orders')">
        <span>📋 我的订单</span><span class="arrow">›</span>
      </div>
      <div class="row" @click="$router.push('/u/address')">
        <span>📍 收货地址</span><span class="arrow">›</span>
      </div>
      <div class="row" @click="about">
        <span>ℹ️ 关于苍穹外卖</span><span class="arrow">›</span>
      </div>
    </div>

    <div class="panel">
      <div class="row" @click="logout"><span class="danger">退出登录</span></div>
    </div>

    <div class="copy">苍穹外卖 · 课程演示版</div>
  </div>
</template>

<script setup>
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'

const router = useRouter()

const about = () => {
  ElMessageBox.alert('苍穹外卖是黑马程序员经典实战项目，本版本已补齐后端业务模块并配套 Vue3 前端，可直接运行演示。', '关于', {
    confirmButtonText: '知道了'
  })
}

const logout = () => {
  localStorage.removeItem('sky_user_token')
  localStorage.removeItem('sky_user_openid')
  router.push('/u/login')
}
</script>

<style scoped>
.mine {
  min-height: 100%;
  background: #f7f8fa;
}

.profile {
  background: linear-gradient(135deg, #f7a34f, #ef8f3c);
  padding: 30px 20px 36px;
  display: flex;
  align-items: center;
  gap: 14px;
  color: #fff;
}

.avatar {
  width: 58px;
  height: 58px;
  border-radius: 29px;
  background: rgba(255, 255, 255, 0.9);
  color: #ef8f3c;
  font-size: 24px;
  font-weight: 700;
  display: flex;
  align-items: center;
  justify-content: center;
}

.name {
  font-size: 18px;
  font-weight: 700;
}

.phone {
  font-size: 12px;
  opacity: 0.85;
  margin-top: 4px;
}

.panel {
  background: #fff;
  border-radius: 12px;
  margin: 12px;
  overflow: hidden;
}

.panel:first-of-type {
  margin-top: -16px;
}

.row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 15px 16px;
  font-size: 14px;
  color: #303133;
  border-bottom: 1px solid #f7f7f7;
  cursor: pointer;
}

.row:last-child {
  border-bottom: none;
}

.arrow {
  color: #c0c4cc;
  font-size: 18px;
}

.danger {
  color: #f56c6c;
}

.copy {
  text-align: center;
  color: #b0b3b8;
  font-size: 11px;
  margin-top: 30px;
}
</style>
