<template>
  <div class="login">
    <div class="hero">
      <div class="logo">苍</div>
      <h1>苍穹外卖</h1>
      <p>新鲜现做 · 30 分钟送达</p>
    </div>
    <div class="card">
      <h2>欢迎回来</h2>
      <p class="sub">使用微信登录即可开始点餐</p>
      <el-button type="success" size="large" class="wx" :loading="loading" @click="login">
        <span class="wx-icon">💬</span> 微信一键登录
      </el-button>
      <div class="agree">登录即代表同意《用户协议》与《隐私政策》</div>
      <div class="admin-link"><a href="#/admin/login">我是商家，进入管理后台 →</a></div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { userLogin } from '../../api'

const router = useRouter()
const loading = ref(false)

const login = async () => {
  loading.value = true
  try {
    const code = 'demo'
    const data = await userLogin(code)
    localStorage.setItem('sky_user_token', data.token)
    localStorage.setItem('sky_user_openid', data.openid)
    ElMessage.success('登录成功')
    router.push('/u/menu')
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.login {
  min-height: 100%;
  background: linear-gradient(170deg, #f7a34f 0%, #f6b979 40%, #f7f8fa 40.1%);
  padding: 40px 22px;
}

.hero {
  text-align: center;
  color: #fff;
  padding-bottom: 26px;
}

.logo {
  width: 64px;
  height: 64px;
  margin: 0 auto 12px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.9);
  color: #ef8f3c;
  font-size: 32px;
  font-weight: 700;
  display: flex;
  align-items: center;
  justify-content: center;
}

.hero h1 {
  margin: 0 0 6px;
  font-size: 24px;
  letter-spacing: 2px;
}

.hero p {
  margin: 0;
  font-size: 13px;
  opacity: 0.9;
}

.card {
  background: #fff;
  border-radius: 18px;
  padding: 28px 22px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
}

.card h2 {
  margin: 0 0 6px;
  font-size: 20px;
}

.sub {
  color: #909399;
  font-size: 13px;
  margin: 0 0 24px;
}

.wx {
  width: 100%;
  background: #07c160;
  border-color: #07c160;
  font-size: 16px;
}

.wx-icon {
  margin-right: 6px;
}

.agree {
  margin-top: 16px;
  font-size: 11px;
  color: #b0b3b8;
  text-align: center;
}

.admin-link {
  margin-top: 28px;
  text-align: center;
  font-size: 13px;
}

.admin-link a {
  color: #ef8f3c;
}
</style>
