import { defineStore } from 'pinia'

export const useMainStore = defineStore('main', {
  state: () => ({
    user: null, // 当前登录用户
    movies: [], // 电影列表
    comments: [], // 评论列表
    loading: false // 加载状态
  }),
  
  getters: {
    isLoggedIn: (state) => !!state.user,
    getUser: (state) => state.user,
    getAllMovies: (state) => state.movies,
    getCommentsByMovieId: (state) => (movieId) => {
      return state.comments.filter(comment => comment.movieId === movieId)
    }
  },
  
  actions: {
    // 用户登录
    login(username, password) {
      // 模拟登录，实际项目中应调用后端API
      if (username && password) {
        this.user = { id: 1, username }
        // 保存用户到localStorage
        localStorage.setItem('user', JSON.stringify({ id: 1, username }))
        return true
      }
      return false
    },
    
    // 用户注册
    register(username, password, email) {
      // 模拟注册，实际项目中应调用后端API
      if (username && password && email) {
        // 这里我们只是模拟注册成功，实际应用中需要验证
        return true
      }
      return false
    },
    
    // 用户登出
    logout() {
      this.user = null
      localStorage.removeItem('user')
    },
    
    // 初始化用户状态
    initUser() {
      const user = localStorage.getItem('user')
      if (user) {
        this.user = JSON.parse(user)
      }
    },
    
    // 设置电影数据
    setMovies(movies) {
      this.movies = movies
    },
    
    // 添加评论
    addComment(movieId, content, author) {
      const newComment = {
        id: Date.now(), // 使用时间戳作为ID
        movieId,
        content,
        author,
        createdAt: new Date().toISOString()
      }
      this.comments.push(newComment)
    },
    
    // 设置加载状态
    setLoading(status) {
      this.loading = status
    }
  }
})