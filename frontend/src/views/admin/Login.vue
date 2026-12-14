<template>
  <div class="login-page">
    <div class="login-box">
      <div class="left">
        <div class="logo">苍</div>
        <h1>苍穹外卖</h1>
        <p>商家管理后台</p>
        <ul>
          <li>订单全流程管理</li>
          <li>菜品与套餐维护</li>
          <li>营业数据统计分析</li>
        </ul>
      </div>
      <div class="right">
        <h2>账号登录</h2>
        <el-form :model="form" @keyup.enter="submit">
          <el-form-item>
            <el-input v-model="form.username" size="large" placeholder="用户名" :prefix-icon="User" />
          </el-form-item>
          <el-form-item>
            <el-input v-model="form.password" size="large" type="password" show-password placeholder="密码" :prefix-icon="Lock" />
          </el-form-item>
          <el-button type="primary" size="large" class="submit" :loading="loading" @click="submit">登 录</el-button>
        </el-form>
        <div class="hint">演示账号：admin / 123456 <a href="javascript:;" @click="fill">点击填充</a></div>
        <div class="to-user"><a href="#/u/login">我是顾客，去点餐 →</a></div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { User, Lock } from '@element-plus/icons-vue'
import { adminLogin } from '../../api'

const router = useRouter()
const loading = ref(false)
const form = reactive({ username: 'admin', password: '123456' })

const fill = () => {
  form.username = 'admin'
  form.password = '123456'
}

const submit = async () => {
  if (!form.username || !form.password) {
    return ElMessage.warning('请输入用户名和密码')
  }
  loading.value = true
  try {
    const data = await adminLogin(form)
    localStorage.setItem('sky_admin_token', data.token)
    localStorage.setItem('sky_admin_name', data.name || data.userName)
    ElMessage.success('登录成功')
    router.push('/admin/dashboard')
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.login-page {
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #2b2118 0%, #4a3524 45%, #f0a259 100%);
}

.login-box {
  width: 860px;
  height: 470px;
  display: flex;
  border-radius: 18px;
  overflow: hidden;
  box-shadow: 0 20px 60px rgba(0, 0, 0, 0.35);
  background: #fff;
}

.left {
  width: 46%;
  padding: 46px 38px;
  color: #fff;
  background: linear-gradient(150deg, #38281c, #7a5233);
  display: flex;
  flex-direction: column;
}

.logo {
  width: 54px;
  height: 54px;
  border-radius: 14px;
  background: linear-gradient(135deg, #ffc27a, #ef8f3c);
  color: #3a2a1a;
  font-size: 28px;
  font-weight: 700;
  display: flex;
  align-items: center;
  justify-content: center;
}

.left h1 {
  margin: 22px 0 6px;
  font-size: 30px;
  letter-spacing: 2px;
}

.left p {
  margin: 0 0 26px;
  color: rgba(255, 255, 255, 0.65);
}

.left ul {
  padding-left: 18px;
  color: rgba(255, 255, 255, 0.82);
  line-height: 2.1;
  font-size: 14px;
}

.right {
  flex: 1;
  padding: 56px 52px;
}

.right h2 {
  margin: 0 0 26px;
  font-size: 22px;
  color: #2c2c2c;
}

.submit {
  width: 100%;
  margin-top: 6px;
  background: #ef8f3c;
  border-color: #ef8f3c;
}

.hint {
  margin-top: 16px;
  font-size: 13px;
  color: #909399;
}

.hint a {
  color: #ef8f3c;
}

.to-user {
  margin-top: 28px;
  font-size: 13px;
}

.to-user a {
  color: #606266;
}
</style>
