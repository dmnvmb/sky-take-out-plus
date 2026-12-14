<template>
  <div class="menu-page">
    <div class="topbar">
      <div class="shop-name">苍穹外卖 · 望京店</div>
      <div class="shop-state" :class="{ closed: shopStatus === 0 }">
        {{ shopStatus === 0 ? '已打烊' : '营业中 · 约30分钟送达' }}
      </div>
    </div>

    <div class="body">
      <aside class="cats">
        <div
          v-for="c in categories"
          :key="c.id"
          class="cat"
          :class="{ active: activeId === c.id }"
          @click="selectCategory(c)"
        >
          {{ c.name }}
        </div>
      </aside>

      <section class="items">
        <div class="cat-title">{{ activeName }}</div>
        <div v-for="item in items" :key="item.id" class="item">
          <img :src="item.image" class="pic" alt="" />
          <div class="info">
            <div class="name">{{ item.name }}</div>
            <div class="desc">{{ item.description || (item.price ? '' : '') }}</div>
            <div class="bottom">
              <span class="price">￥{{ Number(item.price).toFixed(2) }}</span>
              <button class="add" :disabled="shopStatus === 0" @click="add(item)">+</button>
            </div>
          </div>
        </div>
        <div v-if="!items.length" class="empty">该分类暂无菜品</div>
      </section>
    </div>

    <div class="cartbar" v-if="cartCount > 0">
      <div class="cart-left" @click="showCart = true">
        <div class="cart-icon">🛒<span class="badge">{{ cartCount }}</span></div>
        <div class="cart-amount">￥{{ cartTotal.toFixed(2) }}</div>
      </div>
      <button class="checkout" @click="goCheckout">去结算</button>
    </div>

    <div v-if="showCart" class="mask" @click.self="showCart = false">
      <div class="cart-panel">
        <div class="cart-head">
          <span>已选商品</span>
          <a href="javascript:;" @click="cleanCart">清空</a>
        </div>
        <div v-for="c in cart" :key="c.id" class="cart-item">
          <span class="ci-name">{{ c.name }}<small v-if="c.dishFlavor">（{{ c.dishFlavor }}）</small></span>
          <span class="ci-price">￥{{ Number(c.amount).toFixed(2) }}</span>
          <div class="stepper">
            <button @click="sub(c)">-</button>
            <span>{{ c.number }}</span>
            <button @click="plus(c)">+</button>
          </div>
        </div>
      </div>
    </div>

    <el-dialog v-model="flavorDialog" title="选择口味" width="320px" align-center>
      <div v-for="f in currentFlavors" :key="f.name" class="flavor-block">
        <div class="flavor-name">{{ f.name }}</div>
        <div class="flavor-values">
          <span
            v-for="v in f.value.split(',')"
            :key="v"
            class="flavor-chip"
            :class="{ picked: picked[f.name] === v }"
            @click="picked[f.name] = v"
          >{{ v }}</span>
        </div>
      </div>
      <template #footer>
        <el-button @click="flavorDialog = false">取消</el-button>
        <el-button type="primary" @click="confirmFlavor">加入购物车</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { computed, onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { userCategories, userDishes, userSetmeals, userShopStatus, cartAdd, cartList, cartSub, cartClean } from '../../api'

const router = useRouter()
const categories = ref([])
const items = ref([])
const activeId = ref(null)
const activeType = ref(1)
const activeName = ref('')
const shopStatus = ref(1)
const cart = ref([])
const showCart = ref(false)
const flavorDialog = ref(false)
const currentDish = ref(null)
const currentFlavors = ref([])
const picked = reactive({})

const cartCount = computed(() => cart.value.reduce((s, c) => s + c.number, 0))
const cartTotal = computed(() => cart.value.reduce((s, c) => s + Number(c.amount) * c.number, 0))

const selectCategory = async (c) => {
  activeId.value = c.id
  activeType.value = c.type
  activeName.value = c.name
  if (c.type === 2) {
    items.value = await userSetmeals(c.id)
  } else {
    items.value = await userDishes(c.id)
  }
}

const refreshCart = async () => {
  cart.value = await cartList()
}

const add = async (item) => {
  if (shopStatus.value === 0) return ElMessage.warning('店铺已打烊')
  if (activeType.value === 2) {
    await cartAdd({ setmealId: item.id })
    refreshCart()
    return
  }
  if (item.flavors && item.flavors.length) {
    currentDish.value = item
    currentFlavors.value = item.flavors
    item.flavors.forEach((f) => (picked[f.name] = f.value.split(',')[0]))
    flavorDialog.value = true
    return
  }
  await cartAdd({ dishId: item.id })
  refreshCart()
}

const confirmFlavor = async () => {
  const dishFlavor = currentFlavors.value.map((f) => `${f.name}:${picked[f.name]}`).join(',')
  await cartAdd({ dishId: currentDish.value.id, dishFlavor })
  flavorDialog.value = false
  refreshCart()
}

const plus = async (c) => {
  if (c.dishId) await cartAdd({ dishId: c.dishId, dishFlavor: c.dishFlavor || undefined })
  else await cartAdd({ setmealId: c.setmealId })
  refreshCart()
}

const sub = async (c) => {
  if (c.dishId) await cartSub({ dishId: c.dishId, dishFlavor: c.dishFlavor || undefined })
  else await cartSub({ setmealId: c.setmealId })
  refreshCart()
}

const cleanCart = async () => {
  await cartClean()
  showCart.value = false
  refreshCart()
}

const goCheckout = () => {
  showCart.value = false
  router.push('/u/checkout')
}

onMounted(async () => {
  shopStatus.value = await userShopStatus()
  const [dishCats, setmealCats] = await Promise.all([userCategories(1), userCategories(2)])
  categories.value = [...dishCats, ...setmealCats].sort((a, b) => (a.sort || 0) - (b.sort || 0))
  if (categories.value.length) {
    await selectCategory(categories.value.find((c) => c.type === 1) || categories.value[0])
  }
  await refreshCart()
})
</script>

<style scoped>
.menu-page {
  position: relative;
  height: 100%;
  display: flex;
  flex-direction: column;
  background: #f7f8fa;
}

.body {
  flex: 1;
  min-height: 0;
  display: flex;
}

.topbar {
  background: linear-gradient(135deg, #f7a34f, #ef8f3c);
  color: #fff;
  padding: 16px 18px 18px;
}

.shop-name {
  font-size: 18px;
  font-weight: 700;
}

.shop-state {
  font-size: 12px;
  opacity: 0.9;
  margin-top: 4px;
}

.shop-state.closed {
  opacity: 0.75;
}

.cats {
  width: 92px;
  background: #f1f2f4;
  overflow-y: auto;
  flex-shrink: 0;
}

.cat {
  padding: 14px 8px;
  font-size: 13px;
  color: #606266;
  text-align: center;
  border-left: 3px solid transparent;
}

.cat.active {
  background: #fff;
  color: #ef8f3c;
  font-weight: 600;
  border-left-color: #ef8f3c;
}

.items {
  flex: 1;
  overflow-y: auto;
  padding: 12px;
}

.cat-title {
  font-size: 13px;
  color: #909399;
  margin-bottom: 10px;
}

.item {
  display: flex;
  gap: 10px;
  background: #fff;
  border-radius: 12px;
  padding: 10px;
  margin-bottom: 10px;
}

.pic {
  width: 78px;
  height: 78px;
  border-radius: 10px;
  object-fit: cover;
  background: #f5f5f5;
  flex-shrink: 0;
}

.info {
  flex: 1;
  display: flex;
  flex-direction: column;
  min-width: 0;
}

.name {
  font-size: 14px;
  font-weight: 600;
}

.desc {
  font-size: 11px;
  color: #a0a3a8;
  margin-top: 4px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.bottom {
  margin-top: auto;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.price {
  color: #ef5b3c;
  font-weight: 700;
  font-size: 15px;
}

.add {
  width: 26px;
  height: 26px;
  border-radius: 13px;
  border: none;
  background: #ef8f3c;
  color: #fff;
  font-size: 17px;
  line-height: 1;
  cursor: pointer;
}

.add:disabled {
  background: #ccc;
}

.empty {
  text-align: center;
  color: #b0b3b8;
  font-size: 13px;
  padding: 40px 0;
}

.cartbar {
  margin: 8px 14px 10px;
  flex-shrink: 0;
  height: 52px;
  background: #2f2f2f;
  border-radius: 26px;
  display: flex;
  align-items: center;
  color: #fff;
  overflow: hidden;
}

.cart-left {
  flex: 1;
  display: flex;
  align-items: center;
  gap: 10px;
  padding-left: 18px;
}

.cart-icon {
  position: relative;
  font-size: 20px;
}

.badge {
  position: absolute;
  top: -6px;
  right: -10px;
  background: #ef5b3c;
  color: #fff;
  font-size: 10px;
  padding: 0 5px;
  border-radius: 8px;
}

.cart-amount {
  font-size: 16px;
  font-weight: 600;
}

.checkout {
  width: 108px;
  height: 100%;
  border: none;
  background: #ef8f3c;
  color: #fff;
  font-size: 15px;
  font-weight: 600;
}

.mask {
  position: absolute;
  inset: 0;
  background: rgba(0, 0, 0, 0.45);
  display: flex;
  align-items: flex-end;
}

.cart-panel {
  width: 100%;
  background: #fff;
  border-radius: 16px 16px 0 0;
  padding: 16px;
  max-height: 60%;
  overflow-y: auto;
  margin-bottom: 0;
}

.cart-head {
  display: flex;
  justify-content: space-between;
  font-size: 14px;
  margin-bottom: 12px;
}

.cart-head a {
  color: #909399;
  font-size: 12px;
}

.cart-item {
  display: flex;
  align-items: center;
  padding: 9px 0;
  border-bottom: 1px solid #f5f5f5;
}

.ci-name {
  flex: 1;
  font-size: 13px;
}

.ci-name small {
  color: #909399;
}

.ci-price {
  color: #ef5b3c;
  font-size: 13px;
  margin-right: 12px;
}

.stepper {
  display: flex;
  align-items: center;
  gap: 8px;
}

.stepper button {
  width: 22px;
  height: 22px;
  border-radius: 11px;
  border: 1px solid #ef8f3c;
  background: #fff;
  color: #ef8f3c;
  line-height: 1;
}

.stepper span {
  font-size: 13px;
  min-width: 14px;
  text-align: center;
}

.flavor-block {
  margin-bottom: 14px;
}

.flavor-name {
  font-size: 13px;
  color: #606266;
  margin-bottom: 8px;
}

.flavor-values {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.flavor-chip {
  padding: 5px 12px;
  border-radius: 14px;
  background: #f4f5f7;
  font-size: 12px;
  color: #606266;
  cursor: pointer;
}

.flavor-chip.picked {
  background: #fff2e3;
  color: #ef8f3c;
  border: 1px solid #ef8f3c;
}
</style>
