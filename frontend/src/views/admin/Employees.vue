<template>
  <div class="page-card">
    <div class="toolbar">
      <el-input v-model="name" placeholder="员工姓名" clearable style="width: 180px" />
      <el-button type="primary" @click="reload">查询</el-button>
      <div style="flex: 1"></div>
      <el-button type="primary" @click="openCreate">+ 新增员工</el-button>
    </div>

    <el-table :data="rows" stripe>
      <el-table-column prop="name" label="姓名" width="120" />
      <el-table-column prop="username" label="用户名" width="140" />
      <el-table-column prop="phone" label="手机号" width="140" />
      <el-table-column label="性别" width="80">
        <template #default="{ row }">{{ row.sex === '1' ? '男' : '女' }}</template>
      </el-table-column>
      <el-table-column prop="idNumber" label="身份证号" min-width="180" />
      <el-table-column label="状态" width="120">
        <template #default="{ row }">
          <el-switch :model-value="row.status === 1" @change="(v) => toggle(row, v)" />
          <span class="state-text">{{ row.status === 1 ? '启用' : '禁用' }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" width="120">
        <template #default="{ row }">
          <el-button link type="primary" @click="openEdit(row)">编辑</el-button>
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

    <el-dialog v-model="dialog" :title="form.id ? '编辑员工' : '新增员工'" width="480px" destroy-on-close>
      <el-form :model="form" label-width="80px">
        <el-form-item label="姓名" required><el-input v-model="form.name" /></el-form-item>
        <el-form-item label="用户名" required><el-input v-model="form.username" /></el-form-item>
        <el-form-item label="手机号"><el-input v-model="form.phone" maxlength="11" /></el-form-item>
        <el-form-item label="性别">
          <el-radio-group v-model="form.sex">
            <el-radio label="1">男</el-radio>
            <el-radio label="0">女</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="身份证号"><el-input v-model="form.idNumber" maxlength="18" /></el-form-item>
      </el-form>
      <div class="tip">新增员工默认密码：123456</div>
      <template #footer>
        <el-button @click="dialog = false">取消</el-button>
        <el-button type="primary" @click="submit">保存</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { ElMessage } from 'element-plus'
import { pageEmployees, saveEmployee, updateEmployee, getEmployee, employeeStatus } from '../../api'

const name = ref('')
const rows = ref([])
const total = ref(0)
const page = ref(1)
const dialog = ref(false)
const form = reactive({ id: null, name: '', username: '', phone: '', sex: '1', idNumber: '' })

const load = async () => {
  const data = await pageEmployees({ page: page.value, pageSize: 10, name: name.value || undefined })
  rows.value = data.records
  total.value = data.total
}

const reload = () => {
  page.value = 1
  load()
}

const openCreate = () => {
  Object.assign(form, { id: null, name: '', username: '', phone: '', sex: '1', idNumber: '' })
  dialog.value = true
}

const openEdit = async (row) => {
  const data = await getEmployee(row.id)
  Object.assign(form, { id: data.id, name: data.name, username: data.username, phone: data.phone, sex: data.sex, idNumber: data.idNumber })
  dialog.value = true
}

const submit = async () => {
  if (!form.name || !form.username) return ElMessage.warning('请填写姓名和用户名')
  if (form.id) await updateEmployee(form)
  else await saveEmployee(form)
  ElMessage.success('保存成功')
  dialog.value = false
  load()
}

const toggle = async (row, value) => {
  await employeeStatus(value ? 1 : 0, row.id)
  row.status = value ? 1 : 0
  ElMessage.success(value ? '已启用' : '已禁用')
}

onMounted(load)
</script>

<style scoped>
.state-text {
  margin-left: 6px;
  font-size: 12px;
  color: #909399;
}

.tip {
  font-size: 12px;
  color: #909399;
  padding-left: 80px;
}
</style>
