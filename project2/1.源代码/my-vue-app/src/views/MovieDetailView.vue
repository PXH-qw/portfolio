<template>
  <div class="movie-detail" v-if="movie">
    <div class="movie-header">
      <img :src="movie.poster" :alt="movie.title" class="movie-poster" @error="useDefaultImage(movie)" />
      <div class="movie-info">
        <h1>{{ movie.title }}</h1>
        <div class="movie-meta">
          <p><strong>年份:</strong> {{ movie.year || '未知' }}</p>
          <p><strong>类型:</strong> {{ (movie.genres || movie.genre).join(', ') }}</p>
          <p><strong>评分:</strong> {{ movie.rating }}/10</p>
          <p><strong>上映日期:</strong> {{ movie.releaseDate || '未知' }}</p>
          <p><strong>片长:</strong> {{ movie.duration || '未知' }}</p>
          <p><strong>票房:</strong> {{ movie.boxOffice || '未知' }}</p>
        </div>
      </div>
    </div>
    
    <div class="movie-additional-info">
      <div class="director-section">
        <h3>导演: <span>{{ movie.director || '未知' }}</span></h3>
      </div>
      
      <div class="cast-section">
        <h3>主演: <span>{{ movie.actors && movie.actors.length > 0 ? movie.actors.join(', ') : '未知' }}</span></h3>
      </div>
      
      <div class="description-section">
        <h3>剧情简介</h3>
        <p class="movie-description">{{ movie.description || '暂无描述' }}</p>
      </div>
    </div>
    
    <div class="comments-section">
      <h2>评论</h2>
      
      <!-- 仅当用户登录时显示评论表单 -->
      <div v-if="isLoggedIn" class="comment-form">
        <el-input 
          v-model="newComment" 
          type="textarea" 
          :rows="4"
          placeholder="写下你的评论..."
        />
        <el-button 
          type="primary" 
          @click="submitComment"
          :disabled="!newComment.trim()"
          class="submit-btn"
        >
          发布评论
        </el-button>
      </div>
      
      <!-- 登录提示 -->
      <div v-else class="login-prompt">
        <p>请先 <router-link to="/login">登录</router-link> 后再发表评论</p>
      </div>
      
      <!-- 评论列表 -->
      <div class="comments-list">
        <div 
          v-for="comment in movieComments" 
          :key="comment.id" 
          class="comment-item"
        >
          <div class="comment-header">
            <strong>{{ comment.author }}</strong>
            <span class="comment-date">{{ formatDate(comment.createdAt) }}</span>
          </div>
          <p class="comment-content">{{ comment.content }}</p>
        </div>
        
        <div v-if="movieComments.length === 0" class="no-comments">
          <p>暂无评论，快来发表第一个评论吧！</p>
        </div>
      </div>
    </div>
  </div>
  
  <div v-else class="loading">
    <p>正在加载电影信息...</p>
  </div>
</template>

<script>
import { ref, computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { useMainStore } from '@/stores'
import { getMovieInfo } from '@/utils/imageApi'
import { getMovieDetail } from '@/utils/movieApi'

export default {
  name: 'MovieDetailView',
  setup() {
    const route = useRoute()
    const mainStore = useMainStore()
    
    const newComment = ref('')
    
    // 模拟电影数据，初始使用默认图片
    const movies = [
      {
        id: 1,
        title: '阿凡达：水之道',
        year: 2022,
        rating: 8.5,
        genre: ['科幻', '冒险', '动作'],
        poster: '/vite.svg',
        description: '《阿凡达：水之道》是詹姆斯·卡梅隆执导的科幻电影，是《阿凡达》的续集。影片讲述了杰克和奈蒂莉组建家庭，育有多个孩子，但当威胁再次来临时，他们被迫离开家园，展开流亡之旅的故事。',
        director: '詹姆斯·卡梅隆',
        cast: '萨姆·沃辛顿, 佐伊·索尔达娜, 西格妮·韦弗, 史蒂芬·朗'
      },
      {
        id: 2,
        title: '泰坦尼克号',
        year: 1997,
        rating: 9.4,
        genre: ['爱情', '灾难', '剧情'],
        poster: '/vite.svg',
        description: '《泰坦尼克号》是詹姆斯·卡梅隆执导的一部史诗浪漫灾难电影。影片以1992年泰坦尼克号沉船事件为背景，讲述了来自不同社会阶层的杰克和露丝之间的爱情故事。',
        director: '詹姆斯·卡梅隆',
        cast: '莱昂纳多·迪卡普里奥, 凯特·温斯莱特, 比利·赞恩, 凯西·贝茨'
      },
      {
        id: 3,
        title: '复仇者联盟：终局之战',
        year: 2019,
        rating: 8.9,
        genre: ['科幻', '动作', '冒险'],
        poster: '/vite.svg',
        description: '《复仇者联盟4：终局之战》是漫威影业出品的超级英雄电影。影片讲述了复仇者们在灭霸消灭宇宙一半生命后，集结起来打响最终战役的故事。',
        director: '安东尼·罗素, 乔·罗素',
        cast: '小罗伯特·唐尼, 克里斯·埃文斯, 马克·鲁法洛, 克里斯·海姆斯沃斯'
      },
      {
        id: 4,
        title: '流浪地球',
        year: 2019,
        rating: 8.1,
        genre: ['科幻', '灾难'],
        poster: '/vite.svg',
        description: '《流浪地球》是中国科幻电影的里程碑之作，改编自刘慈欣同名小说。影片讲述了太阳即将毁灭，人类启动流浪地球计划，试图带着地球一起逃离太阳系，寻找新家园的故事。',
        director: '郭帆',
        cast: '屈楚萧, 吴京, 李光洁, 雷佳音'
      },
      {
        id: 5,
        title: '肖申克的救赎',
        year: 1994,
        rating: 9.7,
        genre: ['剧情'],
        poster: '/vite.svg',
        description: '《肖申克的救赎》改编自斯蒂芬·金的小说，讲述了银行家安迪因谋杀妻子及其情人被判入狱，在肖申克监狱中与狱友瑞德建立深厚友谊，并始终保持希望的故事。',
        director: '弗兰克·德拉邦特',
        cast: '蒂姆·罗宾斯, 摩根·弗里曼, 鲍勃·冈顿, 威廉·赛德勒'
      },
      {
        id: 6,
        title: '星际穿越',
        year: 2014,
        rating: 9.3,
        genre: ['科幻', '冒险'],
        poster: '/vite.svg',
        description: '《星际穿越》是克里斯托弗·诺兰执导的科幻电影。影片讲述了地球人类面临生存危机时，一组宇航员穿越虫洞，前往遥远星系寻找新家园的冒险故事。',
        director: '克里斯托弗·诺兰',
        cast: '马修·麦康纳, 安妮·海瑟薇, 杰西卡·查斯坦, 迈克尔·凯恩'
      }
    ]
    
    // 响应式电影数据，用于更新图片和电影信息
    const movieData = ref([...movies])
    
    // 根据路由参数获取电影详情
    const movie = computed(() => {
      const movieDetail = movieData.value.find(m => m.id == route.params.id)
      // 异步更新电影完整信息
      if (movieDetail) {
        getMovieInfo(movieDetail.title).then(movieInfo => {
          // 保留原始ID，只更新其他信息
          Object.assign(movieDetail, { ...movieInfo, id: movieDetail.id });
          
          // 使用路由参数ID获取电影详细信息，而不是使用API返回的ID
          getMovieDetail(route.params.id).then(detailInfo => {
            Object.assign(movieDetail, detailInfo);
          });
        });
      }
      return movieDetail;
    })
    
    // 获取当前电影的评论
    const movieComments = computed(() => {
      return mainStore.getCommentsByMovieId(parseInt(route.params.id))
    })
    
    // 检查用户是否已登录
    const isLoggedIn = computed(() => {
      return mainStore.isLoggedIn
    })
    
    // 提交评论
    const submitComment = () => {
      if (newComment.value.trim() && isLoggedIn.value) {
        mainStore.addComment(
          parseInt(route.params.id),
          newComment.value,
          mainStore.getUser.username
        )
        newComment.value = '' // 清空输入框
      }
    }
    
    // 格式化日期
    const formatDate = (dateString) => {
      const date = new Date(dateString)
      return date.toLocaleString('zh-CN')
    }
    
    // 图片加载失败时使用默认图片
    const useDefaultImage = (movie) => {
      movie.poster = '/vite.svg';
    }
    
    onMounted(() => {
      // 初始化用户状态
      mainStore.initUser()
    })
    
    return {
      movie,
      newComment,
      movieComments,
      isLoggedIn,
      submitComment,
      formatDate,
      useDefaultImage
    }
  }
}
</script>

<style scoped>
.movie-detail {
  max-width: 1200px;
  margin: 0 auto;
  padding: 20px;
}

.movie-header {
  display: flex;
  gap: 30px;
  margin-bottom: 40px;
  flex-wrap: wrap;
}

.movie-poster {
  flex: 0 0 300px;
  height: 450px;
  object-fit: cover;
  border-radius: 8px;
  box-shadow: 0 4px 15px rgba(0,0,0,0.2);
}

.movie-info {
  flex: 1;
  min-width: 300px;
}

.movie-info h1 {
  font-size: 2.2em;
  margin: 0 0 20px 0;
  color: #333;
}

.movie-meta p {
  margin: 10px 0;
  font-size: 1.1em;
}

.movie-meta p strong {
  color: #555;
  width: 80px;
  display: inline-block;
}

.movie-additional-info {
  margin-bottom: 40px;
}

.movie-additional-info h3 {
  font-size: 1.4em;
  margin: 15px 0 10px 0;
  color: #333;
}

.movie-additional-info h3 span {
  font-weight: normal;
  color: #555;
}

.description-section {
  margin-top: 20px;
}

.movie-description {
  line-height: 1.8;
  color: #444;
  font-size: 1.1em;
}

.comments-section {
  padding-top: 30px;
  border-top: 1px solid #eee;
}

.comments-section h2 {
  margin-bottom: 20px;
}

.comment-form {
  margin-bottom: 30px;
}

.submit-btn {
  margin-top: 10px;
}

.login-prompt {
  background-color: #e3f2fd;
  padding: 15px;
  border-radius: 8px;
  margin-bottom: 30px;
}

.login-prompt a {
  color: #1976d2;
  font-weight: bold;
}

.comments-list {
  margin-top: 20px;
}

.comment-item {
  background: #f9f9f9;
  border-radius: 8px;
  padding: 15px;
  margin-bottom: 15px;
}

.comment-header {
  display: flex;
  justify-content: space-between;
  margin-bottom: 10px;
  border-bottom: 1px solid #eee;
  padding-bottom: 8px;
}

.comment-date {
  color: #888;
  font-size: 0.9em;
}

.comment-content {
  line-height: 1.6;
  color: #333;
}

.no-comments {
  text-align: center;
  padding: 30px;
  color: #888;
}

.loading {
  text-align: center;
  padding: 50px;
  color: #666;
}

@media (max-width: 768px) {
  .movie-header {
    flex-direction: column;
    align-items: center;
  }
  
  .movie-poster {
    flex: none;
    width: 100%;
    max-width: 300px;
    height: 400px;
  }
}
</style>