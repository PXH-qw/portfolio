<template>
  <div id="app">
    <el-container>
      <el-header>
        <div class="nav-container">
          <h1 class="logo">电影评论网</h1>
          <el-menu
            :default-active="activeIndex"
            mode="horizontal"
            @select="handleSelect"
            router
            class="nav-menu"
          >
            <el-menu-item index="/">首页</el-menu-item>
            <el-menu-item index="/movies">电影列表</el-menu-item>
            <el-menu-item v-if="!isLoggedIn" index="/login">登录</el-menu-item>
            <el-menu-item v-if="!isLoggedIn" index="/register">注册</el-menu-item>
            <el-sub-menu v-else>
              <template #title>{{ user?.username }}</template>
              <el-menu-item @click="handleLogout">退出登录</el-menu-item>
            </el-sub-menu>
          </el-menu>
        </div>
      </el-header>
      
      <el-main>
        <router-view />
      </el-main>
      
      <el-footer>
        <div class="footer">
          电影评论网 &copy; 2023
        </div>
      </el-footer>
    </el-container>
  </div>
</template>

<script>
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useMainStore } from './stores'

export default {
  name: 'App',
  setup() {
    const route = useRoute()
    const router = useRouter()
    const mainStore = useMainStore()
    
    const activeIndex = computed(() => route.path)
    
    const isLoggedIn = computed(() => mainStore.isLoggedIn)
    const user = computed(() => mainStore.user)
    
    const handleLogout = () => {
      mainStore.logout()
      router.push('/')
      // 刷新页面以确保状态更新
      window.location.reload()
    }

    // 处理菜单选择事件
    const handleSelect = (key) => {
      router.push(key)
    }
    
    onMounted(() => {
      // 初始化用户状态
      mainStore.initUser()
    })
    
    return {
      activeIndex,
      isLoggedIn,
      user,
      handleSelect,
      handleLogout
    }
  }
}
</script>

<style>
#app {
  min-height: 100vh;
}

.nav-container {
  display: flex;
  justify-content: space-between;
  align-items: center;
  max-width: 1200px;
  margin: 0 auto;
}

.logo {
  margin: 0;
  color: #409EFF;
}

.nav-menu {
  flex: 1;
  max-width: 400px;
  margin-left: 20px;
}

.el-header {
  padding: 0 20px;
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
  background: white;
}

.el-footer {
  background: #f5f5f5;
  padding: 20px;
  text-align: center;
  margin-top: 40px;
}

.footer {
  color: #666;
}
</style>