import { createApp } from 'vue'
import { createPinia } from 'pinia'
import ElementPlus from 'element-plus'
import 'element-plus/dist/index.css'
import App from './App.vue'
import router from './router'

const app = createApp(App)
const pinia = createPinia()

app.use(pinia)
app.use(router)
app.use(ElementPlus)

// 初始化用户状态
const mainStore = pinia.state.value
if (localStorage.getItem('user')) {
  // 如果需要在main.js中初始化用户，可以传递一个函数到app.mount之后执行
}

app.mount('#app')