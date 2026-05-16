<template>
  <div class="min-h-screen flex items-center justify-center bg-slate-50 relative overflow-hidden">
    <!-- Sophisticated Background Elements -->
    <div class="absolute top-[-10%] left-[-10%] w-[40%] h-[40%] bg-blue-100 rounded-full mix-blend-multiply filter blur-3xl opacity-30 animate-pulse"></div>
    <div class="absolute bottom-[-10%] right-[-10%] w-[40%] h-[40%] bg-indigo-100 rounded-full mix-blend-multiply filter blur-3xl opacity-30 animate-pulse" style="animation-delay: 2s"></div>
    
    <div class="bg-white/80 backdrop-blur-xl w-full max-w-5xl h-[640px] rounded-3xl shadow-2xl overflow-hidden flex z-10 border border-white/20">
      <!-- Brand Side -->
      <div class="hidden lg:flex w-1/2 bg-gradient-to-br from-slate-900 via-blue-900 to-slate-900 p-16 flex-col justify-between relative overflow-hidden text-left">
        <div class="absolute inset-0 opacity-20 pointer-events-none">
          <svg class="w-full h-full" viewBox="0 0 100 100" preserveAspectRatio="none">
            <path d="M0 0 L100 0 L100 100 L0 100 Z" fill="url(#grid)" />
            <defs>
              <pattern id="grid" width="10" height="10" patternUnits="userSpaceOnUse">
                <path d="M 10 0 L 0 0 0 10" fill="none" stroke="white" stroke-width="0.1"/>
              </pattern>
            </defs>
          </svg>
        </div>
        
        <div class="relative z-10">
          <div class="flex items-center space-x-3 mb-10">
            <div class="w-12 h-12 bg-blue-500 rounded-2xl flex items-center justify-center shadow-lg shadow-blue-500/20">
              <el-icon class="text-white text-2xl"><Notebook /></el-icon>
            </div>
            <span class="text-white text-2xl font-black tracking-tighter uppercase">Smart Book System</span>
          </div>
          <h1 class="text-5xl font-extrabold text-white leading-tight mb-6 text-left">
            智领管理<br/><span class="text-blue-400">高效</span> 阅见未来
          </h1>
          <p class="text-slate-400 text-lg max-w-md leading-relaxed text-left">
            专为现代图书馆与企业级资料室设计的智能化管理终端。
          </p>
        </div>
        
        <div class="flex items-center space-x-8 text-slate-50 relative z-10">
          <div class="flex flex-col">
            <span class="text-white text-2xl font-bold">100%</span>
            <span class="text-xs uppercase tracking-widest text-slate-400">数字化</span>
          </div>
          <div class="flex flex-col">
            <span class="text-white text-2xl font-bold">24/7</span>
            <span class="text-xs uppercase tracking-widest text-slate-400">即时检索</span>
          </div>
        </div>
      </div>
      
      <!-- Login Side -->
      <div class="w-full lg:w-1/2 p-12 lg:p-20 flex flex-col justify-center bg-white/40">
        <div class="max-w-md w-full mx-auto">
          <div class="mb-10 text-left">
            <h2 class="text-3xl font-black text-slate-800 mb-2">管理员登录</h2>
            <p class="text-slate-500">请输入您的账号密码以访问后台系统</p>
          </div>
          
          <el-form 
            :model="loginForm" 
            :rules="rules" 
            ref="loginFormRef" 
            size="large"
          >
            <el-form-item prop="username">
              <el-input 
                v-model="loginForm.username" 
                placeholder="用户名" 
                prefix-icon="User"
                class="premium-input px-2"
              />
            </el-form-item>
            
            <el-form-item prop="password" class="mb-6">
              <el-input 
                v-model="loginForm.password" 
                type="password" 
                placeholder="密码" 
                prefix-icon="Lock"
                show-password
                class="premium-input px-2"
                @keyup.enter="handleLogin"
              />
            </el-form-item>
            
          
            
            <el-button 
              type="primary" 
              class="w-full h-14 text-lg font-bold rounded-2xl shadow-xl shadow-blue-500/20 hover:scale-[1.01] transition-all"
              :loading="loading"
              @click="handleLogin"
            >
              登 录
            </el-button>
          </el-form>
          
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import request from '../api/request'

const router = useRouter()
const loginFormRef = ref(null)
const loading = ref(false)

const loginForm = reactive({
  username: '',
  password: '',
})

const rules = {
  username: [{ required: true, message: '请输入用户名', trigger: 'blur' }],
  password: [{ required: true, message: '请输入密码', trigger: 'blur' }],
}

const handleLogin = async () => {
  if (!loginFormRef.value) return
  
  await loginFormRef.value.validate(async (valid) => {
    if (valid) {
      loading.value = true
      try {
        const res = await request.post('/auth/login', loginForm)
        localStorage.setItem('token', res.data.token)
        localStorage.setItem('username', res.data.username)
        ElMessage.success('登录成功，欢迎回来！')
        router.push('/books')
      } catch (error) {
        console.error(error)
      } finally {
        loading.value = false
      }
    }
  })
}
</script>

<style scoped>
:deep(.el-input__wrapper) {
  @apply rounded-xl;
}
:deep(.el-button--primary) {
  @apply rounded-xl;
}
</style>
