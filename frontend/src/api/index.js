import request from './request'

/* ============ 管理端 ============ */
export const adminLogin = (data) => request.post('/admin/employee/login', data)
export const adminLogout = () => request.post('/admin/employee/logout')

export const getBusinessData = () => request.get('/admin/workspace/businessData')
export const getOverviewOrders = () => request.get('/admin/workspace/overviewOrders')
export const getOverviewDishes = () => request.get('/admin/workspace/overviewDishes')
export const getOverviewSetmeals = () => request.get('/admin/workspace/overviewSetmeals')

export const pageOrders = (params) => request.get('/admin/order/conditionSearch', { params })
export const orderStatistics = () => request.get('/admin/order/statistics')
export const orderDetail = (id) => request.get(`/admin/order/details/${id}`)
export const confirmOrder = (data) => request.put('/admin/order/confirm', data)
export const rejectOrder = (data) => request.put('/admin/order/rejection', data)
export const cancelOrder = (data) => request.put('/admin/order/cancel', data)
export const deliveryOrder = (id) => request.put(`/admin/order/delivery/${id}`)
export const completeOrder = (id) => request.put(`/admin/order/complete/${id}`)

export const pageDishes = (params) => request.get('/admin/dish/page', { params })
export const saveDish = (data) => request.post('/admin/dish', data)
export const updateDish = (data) => request.put('/admin/dish', data)
export const deleteDishes = (ids) => request.delete(`/admin/dish?ids=${ids.join(',')}`)
export const getDish = (id) => request.get(`/admin/dish/${id}`)
export const dishStatus = (status, id) => request.post(`/admin/dish/status/${status}?id=${id}`)

export const pageSetmeals = (params) => request.get('/admin/setmeal/page', { params })
export const saveSetmeal = (data) => request.post('/admin/setmeal', data)
export const updateSetmeal = (data) => request.put('/admin/setmeal', data)
export const deleteSetmeals = (ids) => request.delete(`/admin/setmeal?ids=${ids.join(',')}`)
export const getSetmeal = (id) => request.get(`/admin/setmeal/${id}`)
export const setmealStatus = (status, id) => request.post(`/admin/setmeal/status/${status}?id=${id}`)

export const pageCategories = (params) => request.get('/admin/category/page', { params })
export const listCategories = (type) => request.get('/admin/category/list', { params: { type } })
export const saveCategory = (data) => request.post('/admin/category', data)
export const updateCategory = (data) => request.put('/admin/category', data)
export const deleteCategory = (id) => request.delete(`/admin/category?id=${id}`)
export const categoryStatus = (status, id) => request.post(`/admin/category/status/${status}?id=${id}`)

export const pageEmployees = (params) => request.get('/admin/employee/page', { params })
export const saveEmployee = (data) => request.post('/admin/employee', data)
export const updateEmployee = (data) => request.put('/admin/employee', data)
export const getEmployee = (id) => request.get(`/admin/employee/${id}`)
export const employeeStatus = (status, id) => request.post(`/admin/employee/status/${status}?id=${id}`)

export const getShopStatus = () => request.get('/admin/shop/status')
export const setShopStatus = (status) => request.put(`/admin/shop/${status}`)

export const turnoverStatistics = (params) => request.get('/admin/report/turnoverStatistics', { params })
export const userStatistics = (params) => request.get('/admin/report/userStatistics', { params })
export const ordersStatistics = (params) => request.get('/admin/report/ordersStatistics', { params })
export const top10Report = (params) => request.get('/admin/report/top10', { params })

/* ============ 用户端 ============ */
export const userLogin = (code) => request.post('/user/user/login', { code })
export const userShopStatus = () => request.get('/user/shop/status')
export const userCategories = (type = 1) => request.get('/user/category/list', { params: { type } })
export const userDishes = (categoryId) => request.get('/user/dish/list', { params: { categoryId } })
export const userSetmeals = (categoryId) => request.get('/user/setmeal/list', { params: { categoryId } })

export const cartAdd = (data) => request.post('/user/shoppingCart/add', data)
export const cartList = () => request.get('/user/shoppingCart/list')
export const cartSub = (data) => request.post('/user/shoppingCart/sub', data)
export const cartClean = () => request.delete('/user/shoppingCart/clean')

export const addressList = () => request.get('/user/addressBook/list')
export const addressSave = (data) => request.post('/user/addressBook', data)
export const addressUpdate = (data) => request.put('/user/addressBook', data)
export const addressDelete = (id) => request.delete(`/user/addressBook?id=${id}`)
export const addressDefault = (id) => request.put('/user/addressBook/default', { id })
export const addressGetDefault = () => request.get('/user/addressBook/default')

export const submitOrder = (data) => request.post('/user/order/submit', data)
export const payOrder = (data) => request.put('/user/order/payment', data)
export const historyOrders = (params) => request.get('/user/order/historyPage', { params })
export const userOrderDetail = (id) => request.get(`/user/order/orderDetail/${id}`)
export const cancelUserOrder = (id) => request.put(`/user/order/cancel/${id}`)
export const repetitionOrder = (id) => request.post(`/user/order/repetition/${id}`)
