import { createRouter, createWebHashHistory } from 'vue-router'

const routes = [
  { path: '/', redirect: '/admin/login' },
  { path: '/admin/login', component: () => import('../views/admin/Login.vue') },
  {
    path: '/admin',
    component: () => import('../layouts/AdminLayout.vue'),
    redirect: '/admin/dashboard',
    children: [
      { path: 'dashboard', component: () => import('../views/admin/Dashboard.vue'), meta: { title: '工作台' } },
      { path: 'orders', component: () => import('../views/admin/Orders.vue'), meta: { title: '订单管理' } },
      { path: 'dishes', component: () => import('../views/admin/Dishes.vue'), meta: { title: '菜品管理' } },
      { path: 'setmeals', component: () => import('../views/admin/Setmeals.vue'), meta: { title: '套餐管理' } },
      { path: 'categories', component: () => import('../views/admin/Categories.vue'), meta: { title: '分类管理' } },
      { path: 'employees', component: () => import('../views/admin/Employees.vue'), meta: { title: '员工管理' } },
      { path: 'statistics', component: () => import('../views/admin/Statistics.vue'), meta: { title: '数据统计' } },
      { path: 'shop', component: () => import('../views/admin/ShopStatus.vue'), meta: { title: '营业状态' } }
    ]
  },
  { path: '/u/login', component: () => import('../views/user/Login.vue') },
  {
    path: '/u',
    component: () => import('../layouts/UserLayout.vue'),
    redirect: '/u/menu',
    children: [
      { path: 'menu', component: () => import('../views/user/Menu.vue') },
      { path: 'orders', component: () => import('../views/user/Orders.vue') },
      { path: 'mine', component: () => import('../views/user/Mine.vue') },
      { path: 'checkout', component: () => import('../views/user/Checkout.vue') },
      { path: 'address', component: () => import('../views/user/Address.vue') },
      { path: 'order/:id', component: () => import('../views/user/OrderDetail.vue') }
    ]
  }
]

const router = createRouter({
  history: createWebHashHistory(),
  routes
})

router.beforeEach((to, from, next) => {
  if (to.path.startsWith('/admin') && to.path !== '/admin/login') {
    if (!localStorage.getItem('sky_admin_token')) {
      return next('/admin/login')
    }
  }
  if (to.path.startsWith('/u') && to.path !== '/u/login') {
    if (!localStorage.getItem('sky_user_token')) {
      return next('/u/login')
    }
  }
  next()
})

export default router
