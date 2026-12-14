<template>
  <div class="admin-layout">
    <aside class="sidebar">
      <div class="brand">
        <div class="logo">苍</div>
        <div class="brand-text">
          <strong>苍穹外卖</strong>
          <span>管理后台</span>
        </div>
      </div>
      <el-menu :default-active="$route.path" router class="menu" background-color="#232733" text-color="#b9c0cc" active-text-color="#ffb766">
        <el-menu-item index="/admin/dashboard"><el-icon><Monitor /></el-icon>工作台</el-menu-item>
        <el-menu-item index="/admin/orders"><el-icon><List /></el-icon>订单管理</el-menu-item>
        <el-menu-item index="/admin/dishes"><el-icon><Bowl /></el-icon>菜品管理</el-menu-item>
        <el-menu-item index="/admin/setmeals"><el-icon><TakeawayBox /></el-icon>套餐管理</el-menu-item>
        <el-menu-item index="/admin/categories"><el-icon><Menu /></el-icon>分类管理</el-menu-item>
        <el-menu-item index="/admin/employees"><el-icon><User /></el-icon>员工管理</el-menu-item>
        <el-menu-item index="/admin/statistics"><el-icon><TrendCharts /></el-icon>数据统计</el-menu-item>
        <el-menu-item index="/admin/shop"><el-icon><Shop /></el-icon>营业状态</el-menu-item>
      </el-menu>
      <div class="sidebar-tip">
        <a href="#/u/login" target="_blank">打开用户端点餐 →</a>
      </div>
    </aside>

    <div class="main">
      <header class="topbar">
        <div class="crumb">{{ $route.meta.title || '' }}</div>
        <div class="topbar-right">
          <span class="shop-state" :class="{ closed: shopStatus === 0 }">
            {{ shopStatus === 0 ? '店铺已打烊' : '营业中' }}
          </span>
          <el-switch v-model="shopStatus" :active-value="1" :inactive-value="0" @change="changeShop" />
          <el-dropdown @command="onCommand">
            <span class="user-info">
              <el-icon><Avatar /></el-icon>
              {{ adminName }}
              <el-icon><ArrowDown /></el-icon>
            </span>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item command="logout">退出登录</el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </div>
      </header>
      <section class="content">
        <router-view />
      </section>
    </div>
  </div>
</template>

<script setup>
import { onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { adminLogout, getShopStatus, setShopStatus } from '../api'

const router = useRouter()
const shopStatus = ref(1)
const adminName = ref(localStorage.getItem('sky_admin_name') || '管理员')

onMounted(async () => {
  try {
    shopStatus.value = await getShopStatus()
  } catch (e) {
    /* ignore */
  }
})

const changeShop = async (val) => {
  try {
    await setShopStatus(val)
    ElMessage.success(val === 1 ? '已开始营业' : '已打烊')
  } catch (e) {
    shopStatus.value = val === 1 ? 0 : 1
  }
}

const onCommand = async (cmd) => {
  if (cmd === 'logout') {
    try {
      await adminLogout()
    } catch (e) {
      /* ignore */
    }
    localStorage.removeItem('sky_admin_token')
    localStorage.removeItem('sky_admin_name')
    router.push('/admin/login')
  }
}
</script>

<style scoped>
.admin-layout {
  display: flex;
  height: 100%;
}

.sidebar {
  width: 220px;
  background: #232733;
  display: flex;
  flex-direction: column;
  color: #fff;
}

.brand {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 18px 16px;
  border-bottom: 1px solid rgba(255, 255, 255, 0.06);
}

.logo {
  width: 38px;
  height: 38px;
  border-radius: 10px;
  background: linear-gradient(135deg, #ffb766, #f08c3a);
  color: #3a2a1a;
  font-weight: 700;
  font-size: 20px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.brand-text {
  display: flex;
  flex-direction: column;
  line-height: 1.3;
}

.brand-text strong {
  font-size: 16px;
}

.brand-text span {
  font-size: 11px;
  color: #8b93a3;
}

.menu {
  border-right: none;
  flex: 1;
  padding-top: 8px;
}

.sidebar-tip {
  padding: 14px 16px;
  font-size: 12px;
  border-top: 1px solid rgba(255, 255, 255, 0.06);
}

.sidebar-tip a {
  color: #ffb766;
}

.main {
  flex: 1;
  display: flex;
  flex-direction: column;
  min-width: 0;
}

.topbar {
  height: 60px;
  background: #fff;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 24px;
  box-shadow: 0 1px 4px rgba(0, 0, 0, 0.05);
}

.crumb {
  font-size: 16px;
  font-weight: 600;
}

.topbar-right {
  display: flex;
  align-items: center;
  gap: 12px;
}

.shop-state {
  font-size: 13px;
  color: #f08c3a;
}

.shop-state.closed {
  color: #909399;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 6px;
  cursor: pointer;
  font-size: 14px;
  color: #333;
}

.content {
  flex: 1;
  overflow: auto;
  padding: 20px 24px 30px;
}
</style>
