<template>
  <div class="movie-list">
    <h1>电影列表</h1>
    
    <div class="filter-section">
      <el-input 
        v-model="searchQuery" 
        placeholder="搜索电影..." 
        prefix-icon="Search"
        style="max-width: 300px;"
        clearable
      />
    </div>
    
    <div class="movie-grid">
      <div 
        v-for="movie in paginatedMovies" 
        :key="movie.id" 
        class="movie-card"
        @click="goToMovieDetail(movie.id)"
      >
        <img :src="movie.poster" :alt="movie.title" @error="useDefaultImage(movie)" />
        <div class="movie-info">
          <h3>{{ movie.title }}</h3>
          <p class="year">年份: {{ movie.year }}</p>
          <p class="rating">评分: {{ movie.rating }}</p>
          <p class="genre">类型: {{ (movie.genres || movie.genre).join(', ') }}</p>
        </div>
      </div>
    </div>
    
    <div v-if="filteredMovies.length === 0" class="no-results">
      <p>没有找到匹配的电影</p>
    </div>
    
    <!-- 分页组件 -->
    <div class="pagination-wrapper" v-if="filteredMovies.length > pageSize">
      <el-pagination
        @current-change="handlePageChange"
        :current-page="currentPage"
        :page-size="pageSize"
        :total="filteredMovies.length"
        layout="prev, pager, next, jumper"
      />
    </div>
  </div>
</template>

<script>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { getMovieInfo } from '@/utils/imageApi'

export default {
  name: 'MovieListView',
  setup() {
    const router = useRouter()
    
    // 模拟电影数据，初始使用默认图片
    const movies = ref([
      {
        id: 1,
        title: '阿凡达：水之道',
        year: 2022,
        rating: 8.5,
        genre: ['科幻', '冒险', '动作'],
        poster: '/vite.svg',
        description: '科幻巨制续作，视觉效果震撼'
      },
      {
        id: 2,
        title: '泰坦尼克号',
        year: 1997,
        rating: 9.4,
        genre: ['爱情', '灾难', '剧情'],
        poster: '/vite.svg',
        description: '经典爱情电影，感人至深'
      },
      {
        id: 3,
        title: '复仇者联盟：终局之战',
        year: 2019,
        rating: 8.9,
        genre: ['科幻', '动作', '冒险'],
        poster: '/vite.svg',
        description: '漫威超级英雄史诗终章'
      },
      {
        id: 4,
        title: '流浪地球',
        year: 2019,
        rating: 8.1,
        genre: ['科幻', '灾难'],
        poster: '/vite.svg',
        description: '中国科幻电影里程碑'
      },
      {
        id: 5,
        title: '肖申克的救赎',
        year: 1994,
        rating: 9.7,
        genre: ['剧情'],
        poster: '/vite.svg',
        description: '经典励志电影，关于希望与自由'
      },
      {
        id: 6,
        title: '星际穿越',
        year: 2014,
        rating: 9.3,
        genre: ['科幻', '冒险'],
        poster: '/vite.svg',
        description: '探索宇宙奥秘，展现父女深情'
      },
      {
        id: 7,
        title: '盗梦空间',
        year: 2010,
        rating: 9.4,
        genre: ['科幻', '悬疑', '惊悚'],
        poster: '/vite.svg',
        description: '层层递进的梦境，现实与虚幻的交织'
      },
      {
        id: 8,
        title: '教父',
        year: 1972,
        rating: 9.3,
        genre: ['剧情', '犯罪'],
        poster: '/vite.svg',
        description: '黑帮电影的巅峰之作'
      },
      {
        id: 9,
        title: '当幸福来敲门',
        year: 2006,
        rating: 9.1,
        genre: ['剧情', '传记'],
        poster: '/vite.svg',
        description: '感人至深的父子情，追求幸福的故事'
      },
      {
        id: 10,
        title: '蝙蝠侠：黑暗骑士',
        year: 2008,
        rating: 9.0,
        genre: ['动作', '犯罪', '剧情'],
        poster: '/vite.svg',
        description: '超级英雄电影的杰作，小丑角色经典'
      },
      {
        id: 11,
        title: '千与千寻',
        year: 2001,
        rating: 9.4,
        genre: ['动画', '冒险', '奇幻'],
        poster: '/vite.svg',
        description: '宫崎骏经典动画，充满想象力的世界'
      },
      {
        id: 12,
        title: '美丽人生',
        year: 1997,
        rating: 9.5,
        genre: ['剧情', '喜剧', '战争'],
        poster: '/vite.svg',
        description: '战争背景下的温情与乐观'
      },
      {
        id: 13,
        title: '指环王：王者归来',
        year: 2003,
        rating: 9.2,
        genre: ['冒险', '奇幻', '动作'],
        poster: '/vite.svg',
        description: '史诗奇幻电影的巅峰'
      },
      {
        id: 14,
        title: '让子弹飞',
        year: 2010,
        rating: 8.8,
        genre: ['剧情', '喜剧', '西部'],
        poster: '/vite.svg',
        description: '国产优秀电影，充满智慧与幽默'
      },
      {
        id: 15,
        title: '楚门的世界',
        year: 1998,
        rating: 9.3,
        genre: ['剧情', '科幻', '悬疑'],
        poster: '/vite.svg',
        description: '关于真实与虚假的深刻思考'
      },
      {
        id: 16,
        title: '海上钢琴师',
        year: 1998,
        rating: 9.2,
        genre: ['剧情', '音乐'],
        poster: '/vite.svg',
        description: '音乐与人生的完美结合'
      },
      {
        id: 17,
        title: '机器人总动员',
        year: 2008,
        rating: 9.3,
        genre: ['动画', '科幻', '冒险'],
        poster: '/vite.svg',
        description: '皮克斯经典动画，环保与爱情主题'
      },
      {
        id: 18,
        title: '飞屋环游记',
        year: 2009,
        rating: 9.1,
        genre: ['动画', '冒险', '喜剧'],
        poster: '/vite.svg',
        description: '温馨的冒险故事，老少皆宜'
      },
      {
        id: 19,
        title: '疯狂动物城',
        year: 2016,
        rating: 9.2,
        genre: ['动画', '冒险', '喜剧'],
        poster: '/vite.svg',
        description: '现代都市背景的动物世界，寓意深刻'
      },
      {
        id: 20,
        title: '大话西游之大圣娶亲',
        year: 1995,
        rating: 9.2,
        genre: ['喜剧', '爱情', '奇幻'],
        poster: '/vite.svg',
        description: '经典国产喜剧，爱情与成长的感悟'
      },
      {
        id: 21,
        title: '怦然心动',
        year: 2010,
        rating: 9.0,
        genre: ['剧情', '喜剧', '爱情'],
        poster: '/vite.svg',
        description: '青春成长题材，关于初恋和人生感悟'
      },
      {
        id: 22,
        title: '寻梦环游记',
        year: 2017,
        rating: 9.1,
        genre: ['动画', '冒险', '家庭'],
        poster: '/vite.svg',
        description: '以墨西哥亡灵节为背景的感人故事'
      },
      {
        id: 23,
        title: '阿甘正传',
        year: 1994,
        rating: 9.5,
        genre: ['剧情', '爱情'],
        poster: '/vite.svg',
        description: '通过一个智力障碍者的人生经历展现美国历史'
      },
      {
        id: 24,
        title: '辛德勒的名单',
        year: 1993,
        rating: 9.5,
        genre: ['剧情', '历史', '战争'],
        poster: '/vite.svg',
        description: '二战时期德国商人救助犹太人的故事'
      },
      {
        id: 25,
        title: '低俗小说',
        year: 1994,
        rating: 9.0,
        genre: ['剧情', '犯罪'],
        poster: '/vite.svg',
        description: '非线性叙事的经典之作'
      }
    ])
    
    const searchQuery = ref('')
    const currentPage = ref(1)
    const pageSize = ref(8) // 一行4部电影，两行共8部电影
    
    // 根据搜索查询过滤电影
    const filteredMovies = computed(() => {
      if (!searchQuery.value) {
        return movies.value
      }
      
      return movies.value.filter(movie => 
        movie.title.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
        (movie.genres || movie.genre).some(g => g.toLowerCase().includes(searchQuery.value.toLowerCase()))
      )
    })
    
    // 分页后的电影列表
    const paginatedMovies = computed(() => {
      const start = (currentPage.value - 1) * pageSize.value
      const end = start + pageSize.value
      return filteredMovies.value.slice(start, end)
    })
    
    // 处理页面变化
    const handlePageChange = (page) => {
      currentPage.value = page
      window.scrollTo({ top: 0, behavior: 'smooth' })
    }
    
    // 异步加载电影信息
    onMounted(async () => {
      // 更新每部电影的完整信息
      for (let i = 0; i < movies.value.length; i++) {
        const movie = movies.value[i];
        const movieInfo = await getMovieInfo(movie.title);
        // 使用完整电影信息更新电影对象，但保留原始ID
        Object.assign(movie, { ...movieInfo, id: movie.id });
      }
    })
    
    // 图片加载失败时使用默认图片
    const useDefaultImage = (movie) => {
      movie.poster = '/vite.svg';
    }
    
    const goToMovieDetail = (id) => {
      router.push(`/movie/${id}`)
    }
    
    return {
      searchQuery,
      filteredMovies,
      paginatedMovies,
      currentPage,
      pageSize,
      goToMovieDetail,
      useDefaultImage,
      handlePageChange
    }
  }
}
</script>

<style scoped>
.movie-list {
  max-width: 1200px;
  margin: 0 auto;
  padding: 20px;
}

.movie-list h1 {
  text-align: center;
  margin-bottom: 30px;
}

.filter-section {
  display: flex;
  justify-content: center;
  margin-bottom: 30px;
}

.movie-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 25px;
}

.movie-card {
  cursor: pointer;
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 4px 8px rgba(0,0,0,0.1);
  transition: transform 0.3s ease;
  background: white;
  display: flex;
  flex-direction: column;
}

.movie-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 16px rgba(0,0,0,0.2);
}

.movie-card img {
  width: 100%;
  height: 300px;
  object-fit: cover;
}

.movie-info {
  padding: 15px;
  flex-grow: 1;
  display: flex;
  flex-direction: column;
}

.movie-info h3 {
  margin: 0 0 10px 0;
  font-size: 1.1em;
  height: 40px;
  overflow: hidden;
}

.movie-info .year,
.movie-info .rating,
.movie-info .genre {
  margin: 5px 0;
  font-size: 0.9em;
  color: #666;
}

.no-results {
  text-align: center;
  padding: 40px;
  color: #666;
}

.pagination-wrapper {
  margin-top: 30px;
  display: flex;
  justify-content: center;
}
</style>