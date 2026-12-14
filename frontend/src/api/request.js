import axios from 'axios'
import { ElMessage } from 'element-plus'

const request = axios.create({ timeout: 20000 })

request.interceptors.request.use((config) => {
  const isAdmin = config.url.startsWith('/admin')
  const token = localStorage.getItem(isAdmin ? 'sky_admin_token' : 'sky_user_token')
  if (token) {
    config.headers[isAdmin ? 'token' : 'authentication'] = token
  }
  return config
})

request.interceptors.response.use(
  (response) => {
    const result = response.data
    if (result.code === 1) {
      return result.data
    }
    ElMessage.error(result.msg || '操作失败')
    return Promise.reject(result)
  },
  (error) => {
    if (error.response && error.response.status === 401) {
      const isAdmin = (error.config.url || '').startsWith('/admin')
      if (isAdmin) {
        localStorage.removeItem('sky_admin_token')
        if (!location.hash.includes('/admin/login')) location.hash = '#/admin/login'
      } else {
        localStorage.removeItem('sky_user_token')
        if (!location.hash.includes('/u/login')) location.hash = '#/u/login'
      }
      ElMessage.warning('登录已过期，请重新登录')
      return Promise.reject(error)
    }
    ElMessage.error('网络异常，请确认后端已启动')
    return Promise.reject(error)
  }
)

export default request
