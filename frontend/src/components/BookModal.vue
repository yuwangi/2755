<template>
  <el-dialog
    v-model="visible"
    :title="form.id ? '编辑图书' : '添加图书'"
    width="500px"
    class="modern-dialog"
    destroy-on-close
  >
    <el-form :model="form" :rules="rules" ref="formRef" label-position="top">
      <el-form-item label="书名" prop="title">
        <el-input v-model="form.title" placeholder="请输入书名" />
      </el-form-item>
      <el-form-item label="作者" prop="author">
        <el-input v-model="form.author" placeholder="请输入作者" />
      </el-form-item>
      <div class="grid grid-cols-2 gap-4">
        <el-form-item label="ISBN" prop="isbn">
          <el-input v-model="form.isbn" placeholder="请输入ISBN" />
        </el-form-item>
        <el-form-item label="分类" prop="category">
          <el-select v-model="form.category" placeholder="选择分类" class="w-full">
            <el-option label="名著" value="名著" />
            <el-option label="科幻" value="科幻" />
            <el-option label="文学" value="文学" />
            <el-option label="推理" value="推理" />
            <el-option label="历史" value="历史" />
            <el-option label="其他" value="其他" />
          </el-select>
        </el-form-item>
      </div>
      <el-form-item label="描述" prop="description">
        <el-input 
          v-model="form.description" 
          type="textarea" 
          :rows="3" 
          placeholder="请输入图书描述..." 
        />
      </el-form-item>
    </el-form>
    <template #footer>
      <div class="flex justify-end gap-3 pt-4 border-t">
        <el-button @click="visible = false">取消</el-button>
        <el-button type="primary" :loading="submitting" @click="handleSubmit">
          {{ form.id ? '保存更改' : '立即添加' }}
        </el-button>
      </div>
    </template>
  </el-dialog>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { ElMessage } from 'element-plus'
import request from '../api/request'

const emit = defineEmits(['success'])

const visible = ref(false)
const submitting = ref(false)
const formRef = ref(null)

const initialForm = {
  id: null,
  title: '',
  author: '',
  isbn: '',
  category: '',
  description: ''
}

const form = reactive({ ...initialForm })

const rules = {
  title: [{ required: true, message: '书名不能为空', trigger: 'blur' }],
  author: [{ required: true, message: '作者不能为空', trigger: 'blur' }],
  category: [{ required: true, message: '请选择分类', trigger: 'change' }],
}

const open = (data = null) => {
  if (data) {
    Object.assign(form, data)
  } else {
    Object.assign(form, initialForm)
  }
  visible.value = true
}

const handleSubmit = async () => {
  if (!formRef.value) return
  
  await formRef.value.validate(async (valid) => {
    if (valid) {
      submitting.value = true
      try {
        if (form.id) {
          await request.put('/books', form)
          ElMessage.success('图书信息已更新')
        } else {
          await request.post('/books', form)
          ElMessage.success('图书已成功添加')
        }
        visible.value = false
        emit('success')
      } catch (error) {
        console.error(error)
      } finally {
        submitting.value = false
      }
    }
  })
}

defineExpose({ open })
</script>

<style>
.modern-dialog.el-dialog {
  border-radius: 16px !important;
  overflow: hidden;
}
.modern-dialog .el-dialog__header {
  padding-bottom: 20px;
  border-bottom: 1px solid #f1f5f9;
  margin-right: 0;
}
.modern-dialog .el-dialog__body {
  padding: 24px;
}
.modern-dialog .el-dialog__footer {
  padding: 0 24px 24px;
}
</style>
