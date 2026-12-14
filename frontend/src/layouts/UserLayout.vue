<template>
  <div class="phone-wrap">
    <div class="phone">
      <div class="status-bar">
        <span>9:41</span>
        <span class="dots">●●●  ⚡</span>
      </div>
      <div class="screen">
        <router-view />
      </div>
      <nav v-if="showTab" class="tabbar">
        <router-link to="/u/menu" class="tab" active-class="active">
          <span class="ico">🍽️</span>点餐
        </router-link>
        <router-link to="/u/orders" class="tab" active-class="active">
          <span class="ico">📋</span>订单
        </router-link>
        <router-link to="/u/mine" class="tab" active-class="active">
          <span class="ico">👤</span>我的
        </router-link>
      </nav>
    </div>
    <div class="side-tip">
      <h3>苍穹外卖 · 用户端</h3>
      <p>模拟微信小程序点餐页面，登录、加购、下单、支付全流程可用。</p>
      <p>管理后台：<a href="#/admin/login">点击进入</a></p>
    </div>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import { useRoute } from 'vue-router'

const route = useRoute()
const hidePaths = ['/u/checkout', '/u/address']
const showTab = computed(() => !hidePaths.includes(route.path) && !route.path.startsWith('/u/order/'))
</script>

<style scoped>
.phone-wrap {
  min-height: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 48px;
  background: radial-gradient(circle at 30% 20%, #3a2a1a, #1d1712 60%);
  padding: 24px;
}

.phone {
  width: 420px;
  height: 820px;
  background: #f7f8fa;
  border-radius: 38px;
  box-shadow: 0 24px 70px rgba(0, 0, 0, 0.55);
  overflow: hidden;
  display: flex;
  flex-direction: column;
  position: relative;
}

.status-bar {
  height: 34px;
  padding: 0 24px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  font-size: 12px;
  color: #fff;
  background: #ef8f3c;
}

.dots {
  letter-spacing: 2px;
}

.screen {
  flex: 1;
  overflow-y: auto;
  position: relative;
}

.tabbar {
  height: 62px;
  background: #fff;
  border-top: 1px solid #eee;
  display: flex;
}

.tab {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 2px;
  font-size: 11px;
  color: #9a9a9a;
}

.tab.active {
  color: #ef8f3c;
  font-weight: 600;
}

.ico {
  font-size: 18px;
}

.side-tip {
  color: rgba(255, 255, 255, 0.75);
  max-width: 280px;
}

.side-tip h3 {
  color: #fff;
  margin: 0 0 12px;
}

.side-tip p {
  font-size: 13px;
  line-height: 1.9;
}

.side-tip a {
  color: #ffb766;
}
</style>
