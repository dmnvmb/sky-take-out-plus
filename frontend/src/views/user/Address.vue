<template>
  <div class="addr-page">
    <div class="nav">
      <button class="back" @click="$router.back()">‹</button>
      <span>收货地址</span>
      <span style="width: 30px"></span>
    </div>

    <div class="list">
      <div v-for="a in list" :key="a.id" class="addr" :class="{ active: a.isDefault === 1 }">
        <div class="head">
          <span class="name">{{ a.consignee }}</span>
          <span class="phone">{{ a.phone }}</span>
          <span v-if="a.isDefault === 1" class="tag">默认</span>
          <span v-if="a.label" class="label">{{ a.label }}</span>
        </div>
        <div class="detail">{{ a.provinceName }}{{ a.cityName }}{{ a.districtName }}{{ a.detail }}</div>
        <div class="ops">
          <a v-if="a.isDefault !== 1" @click="setDefault(a)">设为默认</a>
          <a @click="edit(a)">编辑</a>
          <a class="del" @click="remove(a)">删除</a>
        </div>
      </div>
      <div v-if="!list.length" class="empty">还没有收货地址</div>
    </div>

    <button class="add" @click="create">+ 新增收货地址</button>

    <el-dialog v-model="dialog" :title="form.id ? '编辑地址' : '新增地址'" width="330px" align-center>
      <el-form :model="form" label-width="70px">
        <el-form-item label="收货人"><el-input v-model="form.consignee" /></el-form-item>
        <el-form-item label="手机号"><el-input v-model="form.phone" maxlength="11" /></el-form-item>
        <el-form-item label="省市区"><el-input v-model="form.provinceName" placeholder="如 北京市朝阳区" /></el-form-item>
        <el-form-item label="详细地址"><el-input v-model="form.detail" type="textarea" :rows="2" /></el-form-item>
        <el-form-item label="标签">
          <el-radio-group v-model="form.label">
            <el-radio-button label="家" />
            <el-radio-button label="公司" />
            <el-radio-button label="学校" />
          </el-radio-group>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialog = false">取消</el-button>
        <el-button type="primary" @click="save">保存</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { onMounted, reactive, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { addressList, addressSave, addressUpdate, addressDelete, addressDefault } from '../../api'

const list = ref([])
const dialog = ref(false)
const form = reactive({ id: null, consignee: '', phone: '', provinceName: '', detail: '', label: '家', sex: '0' })

const load = async () => {
  list.value = await addressList()
}

const create = () => {
  Object.assign(form, { id: null, consignee: '', phone: '', provinceName: '', detail: '', label: '家', sex: '0' })
  dialog.value = true
}

const edit = (a) => {
  Object.assign(form, { ...a })
  dialog.value = true
}

const save = async () => {
  if (!form.consignee || !form.phone || !form.detail) return ElMessage.warning('请填写收货人、手机号和详细地址')
  if (form.id) await addressUpdate(form)
  else await addressSave(form)
  dialog.value = false
  ElMessage.success('保存成功')
  load()
}

const setDefault = async (a) => {
  await addressDefault(a.id)
  ElMessage.success('已设为默认地址')
  load()
}

const remove = async (a) => {
  await ElMessageBox.confirm('确定删除这个地址吗？', '提示', { type: 'warning' })
  await addressDelete(a.id)
  load()
}

onMounted(load)
</script>

<style scoped>
.addr-page {
  min-height: 100%;
  background: #f7f8fa;
  padding-bottom: 80px;
}

.nav {
  height: 46px;
  background: #fff;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 14px;
  font-size: 16px;
  font-weight: 600;
}

.back {
  border: none;
  background: transparent;
  font-size: 24px;
  width: 30px;
  color: #333;
}

.list {
  padding: 12px;
}

.addr {
  background: #fff;
  border-radius: 12px;
  padding: 14px;
  margin-bottom: 10px;
  border: 1px solid transparent;
}

.addr.active {
  border-color: #ef8f3c;
}

.head {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
}

.name {
  font-weight: 600;
}

.phone {
  color: #909399;
  font-size: 13px;
}

.tag {
  background: #fff2e3;
  color: #ef8f3c;
  font-size: 10px;
  padding: 1px 6px;
  border-radius: 8px;
}

.label {
  background: #f4f5f7;
  color: #909399;
  font-size: 10px;
  padding: 1px 6px;
  border-radius: 8px;
}

.detail {
  font-size: 12px;
  color: #606266;
  margin: 8px 0 10px;
  line-height: 1.6;
}

.ops {
  display: flex;
  gap: 14px;
  font-size: 12px;
  border-top: 1px dashed #f0f0f0;
  padding-top: 10px;
}

.ops a {
  color: #606266;
  cursor: pointer;
}

.ops .del {
  color: #f56c6c;
}

.empty {
  text-align: center;
  color: #b0b3b8;
  font-size: 13px;
  padding: 50px 0;
}

.add {
  position: sticky;
  bottom: 16px;
  display: block;
  width: calc(100% - 32px);
  margin: 0 16px;
  height: 46px;
  border: none;
  border-radius: 23px;
  background: #ef8f3c;
  color: #fff;
  font-size: 15px;
  font-weight: 600;
}
</style>
