<template>
  <div class="page-card">
    <div class="toolbar">
      <el-input v-model="query.name" placeholder="套餐名称" clearable style="width: 170px" />
      <el-select v-model="query.categoryId" placeholder="全部套餐分类" clearable style="width: 170px">
        <el-option v-for="c in categories" :key="c.id" :label="c.name" :value="c.id" />
      </el-select>
      <el-select v-model="query.status" placeholder="售卖状态" clearable style="width: 140px">
        <el-option label="起售" :value="1" />
        <el-option label="停售" :value="0" />
      </el-select>
      <el-button type="primary" @click="search">查询</el-button>
      <el-button @click="reset">重置</el-button>
      <div style="flex: 1"></div>
      <el-button type="primary" @click="openCreate">+ 新增套餐</el-button>
    </div>

    <el-table :data="rows" stripe>
      <el-table-column label="图片" width="90">
        <template #default="{ row }"><img :src="row.image" class="thumb" alt="" /></template>
      </el-table-column>
      <el-table-column prop="name" label="套餐名称" min-width="150" />
      <el-table-column prop="categoryName" label="分类" width="120" />
      <el-table-column label="套餐价" width="100">
        <template #default="{ row }">￥{{ Number(row.price).toFixed(2) }}</template>
      </el-table-column>
      <el-table-column prop="description" label="包含菜品" min-width="220" show-overflow-tooltip />
      <el-table-column label="状态" width="110">
        <template #default="{ row }">
          <el-switch :model-value="row.status === 1" @change="(v) => toggle(row, v)" />
          <span class="state-text">{{ row.status === 1 ? '起售' : '停售' }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" width="150" fixed="right">
        <template #default="{ row }">
          <el-button link type="primary" @click="openEdit(row)">修改</el-button>
          <el-button link type="danger" @click="remove(row)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <div class="pager">
      <el-pagination
        v-model:current-page="query.page"
        v-model:page-size="query.pageSize"
        :total="total"
        layout="total, prev, pager, next"
        @current-change="load"
      />
    </div>

    <el-dialog v-model="dialog" :title="form.id ? '修改套餐' : '新增套餐'" width="640px" destroy-on-close>
      <el-form :model="form" label-width="90px">
        <el-form-item label="套餐名称" required>
          <el-input v-model="form.name" />
        </el-form-item>
        <el-form-item label="套餐分类" required>
          <el-select v-model="form.categoryId" style="width: 100%">
            <el-option v-for="c in categories" :key="c.id" :label="c.name" :value="c.id" />
          </el-select>
        </el-form-item>
        <el-form-item label="套餐价格" required>
          <el-input-number v-model="form.price" :min="0" :precision="2" />
        </el-form-item>
        <el-form-item label="套餐图片">
          <el-upload :action="uploadUrl" :headers="{ token }" :show-file-list="false" :on-success="onUpload">
            <img v-if="form.image" :src="form.image" class="upload-img" alt="" />
            <div v-else class="upload-holder">+ 上传图片</div>
          </el-upload>
        </el-form-item>
        <el-form-item label="套餐描述">
          <el-input v-model="form.description" type="textarea" :rows="2" />
        </el-form-item>
        <el-form-item label="套餐菜品">
          <div style="width: 100%">
            <div v-for="(item, idx) in form.setmealDishes" :key="idx" class="dish-row">
              <el-select v-model="item.dishId" placeholder="选择菜品" filterable style="width: 200px" @change="(v) => pickDish(item, v)">
                <el-option v-for="d in dishes" :key="d.id" :label="`${d.name}（￥${d.price}）`" :value="d.id" />
              </el-select>
              <el-input-number v-model="item.copies" :min="1" :max="10" size="default" />
              <span class="copies">份</span>
              <el-button link type="danger" @click="form.setmealDishes.splice(idx, 1)">删除</el-button>
            </div>
            <el-button link type="primary" @click="addDish">+ 添加菜品</el-button>
          </div>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialog = false">取消</el-button>
        <el-button type="primary" @click="submit">保存</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  pageSetmeals,
  saveSetmeal,
  updateSetmeal,
  deleteSetmeals,
  getSetmeal,
  setmealStatus,
  listCategories,
  pageDishes
} from '../../api'

const rows = ref([])
const total = ref(0)
const categories = ref([])
const dishes = ref([])
const dialog = ref(false)
const token = localStorage.getItem('sky_admin_token') || ''
const uploadUrl = '/admin/common/upload'
const query = reactive({ page: 1, pageSize: 10, name: '', categoryId: null, status: null })
const form = reactive({ id: null, name: '', categoryId: null, price: 0, image: '', description: '', setmealDishes: [] })

const load = async () => {
  const params = { page: query.page, pageSize: query.pageSize }
  if (query.name) params.name = query.name
  if (query.categoryId) params.categoryId = query.categoryId
  if (query.status !== null && query.status !== '') params.status = query.status
  const data = await pageSetmeals(params)
  rows.value = data.records
  total.value = data.total
}

const search = () => {
  query.page = 1
  load()
}

const reset = () => {
  query.name = ''
  query.categoryId = null
  query.status = null
  search()
}

const openCreate = () => {
  Object.assign(form, { id: null, name: '', categoryId: null, price: 0, image: '', description: '', setmealDishes: [] })
  dialog.value = true
}

const openEdit = async (row) => {
  const data = await getSetmeal(row.id)
  Object.assign(form, {
    id: data.id,
    name: data.name,
    categoryId: data.categoryId,
    price: Number(data.price),
    image: data.image,
    description: data.description,
    setmealDishes: (data.setmealDishes || []).map((d) => ({ dishId: d.dishId, name: d.name, price: Number(d.price), copies: d.copies }))
  })
  dialog.value = true
}

const addDish = () => form.setmealDishes.push({ dishId: null, name: '', price: 0, copies: 1 })

const pickDish = (item, dishId) => {
  const d = dishes.value.find((x) => x.id === dishId)
  if (d) {
    item.name = d.name
    item.price = Number(d.price)
  }
}

const onUpload = (res) => {
  if (res.code === 1) {
    form.image = res.data
  } else {
    ElMessage.error(res.msg || '上传失败')
  }
}

const submit = async () => {
  if (!form.name || !form.categoryId) return ElMessage.warning('请填写套餐名称和分类')
  const payload = { ...form, price: Number(form.price), setmealDishes: form.setmealDishes.filter((d) => d.dishId) }
  if (form.id) await updateSetmeal(payload)
  else await saveSetmeal(payload)
  ElMessage.success('保存成功')
  dialog.value = false
  load()
}

const toggle = async (row, value) => {
  try {
    await setmealStatus(value ? 1 : 0, row.id)
    row.status = value ? 1 : 0
    ElMessage.success(value ? '已起售' : '已停售')
  } catch (e) {
    /* 套餐内有停售菜品时后端会返回提示 */
  }
}

const remove = async (row) => {
  await ElMessageBox.confirm(`确定删除「${row.name}」吗？`, '提示', { type: 'warning' })
  await deleteSetmeals([row.id])
  ElMessage.success('已删除')
  load()
}

onMounted(async () => {
  categories.value = await listCategories(2)
  const data = await pageDishes({ page: 1, pageSize: 200 })
  dishes.value = data.records
  load()
})
</script>

<style scoped>
.thumb {
  width: 46px;
  height: 46px;
  border-radius: 8px;
  object-fit: cover;
  background: #f7f7f7;
}

.state-text {
  margin-left: 6px;
  font-size: 12px;
  color: #909399;
}

.upload-img {
  width: 110px;
  height: 110px;
  border-radius: 8px;
  object-fit: cover;
}

.upload-holder {
  width: 110px;
  height: 110px;
  border: 1px dashed #dcdfe6;
  border-radius: 8px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #909399;
  font-size: 13px;
}

.dish-row {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 8px;
}

.copies {
  color: #909399;
  font-size: 13px;
}
</style>
