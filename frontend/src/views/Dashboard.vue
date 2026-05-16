<template>
  <el-container class="h-screen bg-gray-50">
    <el-aside width="240px" class="bg-[#1e293b] text-white overflow-hidden flex flex-col transition-all duration-300">
      <div class="h-16 flex items-center px-6 border-b border-gray-700">
        <el-icon class="text-2xl text-primary-400 mr-2"><Management /></el-icon>
        <span class="text-lg font-bold truncate">图书管理中心</span>
      </div>
      
      <el-menu
        active-text-color="#60a5fa"
        background-color="#0f172a"
        class="border-none flex-1"
        :default-active="activeMenu"
        text-color="#94a3b8"
        router
      >
        <el-menu-item index="/books" class="hover:bg-slate-800 rounded-lg mx-2 my-1">
          <el-icon><Notebook /></el-icon>
          <span>图书资源管理</span>
        </el-menu-item>
      </el-menu>
    </el-aside>
    
    <el-container>
      <el-header class="bg-white border-b flex items-center justify-between px-8 shadow-sm z-10 h-16">
        <div class="flex items-center">
          <div class="bg-blue-50 p-2 rounded-lg mr-4">
            <el-icon class="text-xl text-blue-600"><Monitor /></el-icon>
          </div>
          <el-breadcrumb separator="/">
            <el-breadcrumb-item>管理端</el-breadcrumb-item>
            <el-breadcrumb-item>{{ currentRouteName }}</el-breadcrumb-item>
          </el-breadcrumb>
        </div>
        
        <div class="flex items-center space-x-6">
          <el-dropdown trigger="click" @command="handleCommand">
            <div class="flex items-center cursor-pointer hover:bg-gray-50 px-3 py-1.5 rounded-full transition-all border border-transparent hover:border-gray-100">
              <el-avatar :size="32" src="https://api.dicebear.com/7.x/avataaars/svg?seed=admin" class="mr-2 ring-2 ring-blue-100" />
              <div class="flex flex-col items-start leading-none">
                <span class="text-sm font-bold text-gray-700">{{ username }}</span>
                <span class="text-[10px] text-gray-400 mt-1 uppercase tracking-wider">Administrator</span>
              </div>
              <el-icon class="ml-2 text-gray-400"><CaretBottom /></el-icon>
            </div>
            <template #dropdown>
              <el-dropdown-menu class="w-40">
                <el-dropdown-item command="logout" class="py-2">
                  <el-icon><SwitchButton /></el-icon>退出登录
                </el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </div>
      </el-header>
      
      <el-main class="p-6 overflow-y-auto">
        <router-view v-slot="{ Component }">
          <transition name="fade" mode="out-in">
            <component :is="Component" />
          </transition>
        </router-view>
      </el-main>
    </el-container>
  </el-container>
</template>

<script setup>
import { computed } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessageBox, ElMessage } from 'element-plus'

const route = useRoute()
const router = useRouter()

const activeMenu = computed(() => route.path)
const username = computed(() => localStorage.getItem('username') || '管理员')

const currentRouteName = computed(() => {
  if (route.path === '/books') return '图书列表'
  return '概览'
})

const handleCommand = (command) => {
  if (command === 'logout') {
    ElMessageBox.confirm('确定要退出登录吗？', '确认退出', {
      type: 'warning',
      confirmButtonText: '确定',
      cancelButtonText: '取消',
    }).then(() => {
      localStorage.removeItem('token')
      localStorage.removeItem('username')
      ElMessage.success('已安全退出')
      router.push('/login')
    })
  }
}
</script>

<style scoped>
.fade-enter-active, .fade-leave-active {
  transition: opacity 0.2s ease;
}
.fade-enter-from, .fade-leave-to {
  opacity: 0;
}

:deep(.el-menu-item.is-active) {
  background-color: rgba(56, 189, 248, 0.1);
  border-right: 3px solid #38bdf8;
}
</style>
