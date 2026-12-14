<template>
  <div class="page-card">
    <el-tabs v-model="type" @tab-change="reload">
      <el-tab-pane label="菜品分类" name="1" />
      <el-tab-pane label="套餐分类" name="2" />
    </el-tabs>

    <div class="toolbar">
      <el-input v-model="name" placeholder="分类名称" clearable style="width: 180px" />
      <el-button type="primary" @click="reload">查询</el-button>
      <div style="flex: 1"></div>
      <el-button type="primary" @click="openCreate">+ 新增分类</el-button>
    </div>

    <el-table :data="rows" stripe>
      <el-table-column prop="name" label="分类名称" min-width="160" />
      <el-table-column prop="sort" label="排序" width="100" />
      <el-table-column label="状态" width="120">
        <template #default="{ row }">
          <el-switch :model-value="row.status === 1" @change="(v) => toggle(row, v)" />
        </template>
      </el-table-column>
      <el-table-column label="创建时间" width="180">
        <template #default="{ row }">{{ formatTime(row.createTime) }}</template>
      </el-table-column>
      <el-table-column label="操作" width="150">
        <template #default="{ row }">
          <el-button link type="primary" @click="openEdit(row)">修改</el-button>
          <el-button link type="danger" @click="remove(row)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <div class="pager">
      <el-pagination
        v-model:current-page="page"
        :page-size="10"
        :total="total"
        layout="total, prev, pager, next"
        @current-change="load"
      />
    </div>

    <el-dialog v-model="dialog" :title="form.id ? '修改分类' : '新增分类'" width="460px" destroy-on-close>
      <el-form :model="form" label-width="80px">
        <el-form-item label="分类名称" required>
          <el-input v-model="form.name" />
        </el-form-item>
        <el-form-item label="排序">
          <el-input-number v-model="form.sort" :min="0" />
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
import { pageCategories, saveCategory, updateCategory, deleteCategory, categoryStatus } from '../../api'

const type = ref('1')
const name = ref('')
const rows = ref([])
const total = ref(0)
const page = ref(1)
const dialog = ref(false)
const form = reactive({ id: null, name: '', sort: 0 })

const formatTime = (arr) =>
  Array.isArray(arr) ? `${arr[0]}-${String(arr[1]).padStart(2, '0')}-${String(arr[2]).padStart(2, '0')} ${String(arr[3] || 0).padStart(2, '0')}:${String(arr[4] || 0).padStart(2, '0')}` : ''

const load = async () => {
  const data = await pageCategories({ page: page.value, pageSize: 10, type: Number(type.value), name: name.value || undefined })
  rows.value = data.records
  total.value = data.total
}

const reload = () => {
  page.value = 1
  load()
}

const openCreate = () => {
  Object.assign(form, { id: null, name: '', sort: 0 })
  dialog.value = true
}

const openEdit = (row) => {
  Object.assign(form, { id: row.id, name: row.name, sort: row.sort })
  dialog.value = true
}

const submit = async () => {
  if (!form.name) return ElMessage.warning('请输入分类名称')
  const payload = { ...form, type: Number(type.value) }
  if (form.id) await updateCategory(payload)
  else await saveCategory(payload)
  ElMessage.success('保存成功')
  dialog.value = false
  load()
}

const toggle = async (row, value) => {
  await categoryStatus(value ? 1 : 0, row.id)
  row.status = value ? 1 : 0
}

const remove = async (row) => {
  await ElMessageBox.confirm(`确定删除「${row.name}」吗？`, '提示', { type: 'warning' })
  await deleteCategory(row.id)
  ElMessage.success('已删除')
  load()
}

onMounted(load)
</script>
