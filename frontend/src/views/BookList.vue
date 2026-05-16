<template>
  <div >
    <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100 flex flex-col md:flex-row md:items-center justify-between gap-4">
      <div>
        <h2 class="text-2xl font-bold text-gray-800">图书列表</h2>
        <p class="text-gray-500 mt-1">管理系统中的所有图书资源</p>
      </div>
      
      <div class="flex items-center gap-3">
        <el-input
          v-model="searchQuery"
          placeholder="搜索书名、作者或分类..."
          prefix-icon="Search"
          class="w-72 search-input"
          clearable
          @clear="loadBooks"
          @keyup.enter="handleSearch"
        />
        <el-button type="primary" @click="handleSearch" class="px-6 rounded-xl shadow-lg shadow-blue-200">查询</el-button>
        <el-button type="success" icon="Plus" @click="handleAdd" class="px-6 rounded-xl shadow-lg shadow-green-200">添加图书</el-button>
        <el-button circle icon="Refresh" @click="loadBooks" class="hover:rotate-180 transition-all duration-500"></el-button>
      </div>
    </div>

    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
      <el-table 
        v-loading="loading" 
        :data="books" 
        style="width: 100%" 
        class="custom-table"
        header-cell-class-name="bg-slate-50 text-slate-700 font-bold py-4"
        cell-class-name="py-4"
      >
        <el-table-column prop="title" label="书名" min-width="200">
          <template #default="{ row }">
            <div class="flex items-center">
              <div class="w-8 h-8 rounded bg-blue-50 flex items-center justify-center mr-3">
                <el-icon class="text-blue-500"><Notebook /></el-icon>
              </div>
              <span class="font-semibold text-slate-800">{{ row.title }}</span>
            </div>
          </template>
        </el-table-column>
        <el-table-column prop="author" label="作者" min-width="120" />
        <el-table-column prop="category" label="分类" min-width="100">
          <template #default="{ row }">
            <el-tag effect="light" round class="border-none font-medium px-3" :type="getTagType(row.category)">
              {{ row.category }}
            </el-tag>
          </template>
        </el-table-column>
       
        <el-table-column label="操作" width="180" fixed="right" align="center">
          <template #default="{ row }">
            <div class="flex justify-center gap-2">
              <el-button 
                type="primary" 
                link 
                icon="Edit" 
                class="font-bold hover:bg-blue-50 px-2 rounded-lg"
                @click="handleEdit(row)"
              >
                编辑
              </el-button>
              <el-button 
                type="danger" 
                link 
                icon="Delete" 
                class="font-bold hover:bg-red-50 px-2 rounded-lg"
                @click="handleDelete(row)"
              >
                删除
              </el-button>
            </div>
          </template>
        </el-table-column>
      </el-table>
    </div>

    <BookModal ref="bookModalRef" @success="loadBooks" />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { ElMessageBox, ElMessage } from 'element-plus'
import request from '../api/request'
import BookModal from '../components/BookModal.vue'

const books = ref([])
const loading = ref(false)
const searchQuery = ref('')
const bookModalRef = ref(null)

const loadBooks = async () => {
  loading.value = true
  try {
    const res = await request.get('/books')
    books.value = res.data
  } catch (error) {
    console.error(error)
  } finally {
    loading.value = false
  }
}

const handleSearch = async () => {
  if (!searchQuery.value) {
    loadBooks()
    return
  }
  loading.value = true
  try {
    const res = await request.get('/books/search', { params: { keyword: searchQuery.value } })
    books.value = res.data
  } catch (error) {
    console.error(error)
  } finally {
    loading.value = false
  }
}

const handleAdd = () => {
  bookModalRef.value.open()
}

const handleEdit = (row) => {
  bookModalRef.value.open(row)
}

const handleDelete = (row) => {
  ElMessageBox.confirm(
    `确定要删除《${row.title}》吗？此操作不可撤销。`,
    '确认删除',
    {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      confirmButtonClass: 'el-button--danger',
      type: 'warning',
    }
  ).then(async () => {
    try {
      await request.delete(`/books/${row.id}`)
      ElMessage.success('图书已成功删除')
      loadBooks()
    } catch (error) {
      console.error(error)
    }
  })
}

const getTagType = (category) => {
  const types = {
    '名著': 'success',
    '科幻': 'primary',
    '文学': 'info',
    '推理': 'warning',
    '历史': 'danger'
  }
  return types[category] || ''
}

onMounted(loadBooks)
</script>

<style scoped>
.custom-table :deep(.el-table__row) {
  @apply transition-colors hover:bg-gray-50;
}
</style>
