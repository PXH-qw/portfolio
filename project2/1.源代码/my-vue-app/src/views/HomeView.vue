<template>
  <div class="home">
    <el-carousel :interval="4000" type="card" height="400px">  <!-- 恢复为400px高度 -->
      <el-carousel-item v-for="movie in carouselMovies" :key="movie.id">
        <div class="carousel-item" @click="goToMovieDetail(movie.id)">
          <img
            :src="movie.poster"
            :alt="movie.title"
            class="carousel-image"
            @error="useDefaultImage(movie)"
          />
          <div class="carousel-text">
            <h2>{{ movie.title }}</h2>
            <!-- 删除详情内容，只保留电影标题 -->
          </div>
        </div>
      </el-carousel-item>
    </el-carousel>

    <div class="content-section">
      <div class="section-header">
        <h2>热门电影推荐</h2>
        <button class="change-button" @click="changeMovies">
          不喜欢？换一换
        </button>
      </div>
      <div class="movie-grid">
        <div
          v-for="movie in displayedMovies"
          :key="movie.id"
          class="movie-card"
          @click="goToMovieDetail(movie.id)"
        >
          <img
            :src="movie.poster"
            :alt="movie.title"
            @error="useDefaultImage(movie)"
          />
          <h3>{{ movie.title }}</h3>
          <p>评分: {{ movie.rating }}</p>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import { ref, onMounted } from "vue";
import { useRouter } from "vue-router";
import { useMainStore } from "@/stores";
import { getMovieInfo } from "@/utils/imageApi";

export default {
  name: "HomeView",
  setup() {
    const router = useRouter();
    const mainStore = useMainStore();

    // 模拟热门电影数据，初始使用默认图片
    const allMovies = ref([
      {
        id: 1,
        title: "阿凡达：水之道",
        description: "科幻巨制续作，视觉效果震撼",
        poster: "/vite.svg",
        rating: 8.5,
      },
      {
        id: 2,
        title: "泰坦尼克号",
        description: "经典爱情电影，感人至深",
        poster: "/vite.svg",
        rating: 9.4,
      },
      {
        id: 3,
        title: "复仇者联盟：终局之战",
        description: "漫威超级英雄史诗终章",
        poster: "/vite.svg",
        rating: 8.9,
      },
      {
        id: 4,
        title: "流浪地球",
        description: "中国科幻电影里程碑",
        poster: "/vite.svg",
        rating: 8.1,
      },
      {
        id: 5,
        title: "肖申克的救赎",
        description: "经典励志电影，关于希望与自由",
        poster: "/vite.svg",
        rating: 9.7,
      },
      {
        id: 6,
        title: "星际穿越",
        description: "探索宇宙奥秘，展现父女深情",
        poster: "/vite.svg",
        rating: 9.3,
      },
      {
        id: 7,
        title: "盗梦空间",
        description: "层层递进的梦境，现实与虚幻的交织",
        poster: "/vite.svg",
        rating: 9.4,
      },
      {
        id: 8,
        title: "教父",
        description: "黑帮电影的巅峰之作",
        poster: "/vite.svg",
        rating: 9.3,
      },
      {
        id: 9,
        title: "当幸福来敲门",
        description: "感人至深的父子情，追求幸福的故事",
        poster: "/vite.svg",
        rating: 9.1,
      },
      {
        id: 10,
        title: "蝙蝠侠：黑暗骑士",
        description: "超级英雄电影的杰作，小丑角色经典",
        poster: "/vite.svg",
        rating: 9.0,
      },
      {
        id: 11,
        title: "千与千寻",
        description: "宫崎骏经典动画，充满想象力的世界",
        poster: "/vite.svg",
        rating: 9.4,
      },
      {
        id: 12,
        title: "美丽人生",
        description: "战争背景下的温情与乐观",
        poster: "/vite.svg",
        rating: 9.5,
      },
      {
        id: 13,
        title: "指环王：王者归来",
        description: "史诗奇幻电影的巅峰",
        poster: "/vite.svg",
        rating: 9.2,
      },
      {
        id: 14,
        title: "让子弹飞",
        description: "国产优秀电影，充满智慧与幽默",
        poster: "/vite.svg",
        rating: 8.8,
      },
      {
        id: 15,
        title: "楚门的世界",
        description: "关于真实与虚假的深刻思考",
        poster: "/vite.svg",
        rating: 9.3,
      },
      {
        id: 16,
        title: "海上钢琴师",
        description: "音乐与人生的完美结合",
        poster: "/vite.svg",
        rating: 9.2,
      },
      {
        id: 17,
        title: "机器人总动员",
        description: "皮克斯经典动画，环保与爱情主题",
        poster: "/vite.svg",
        rating: 9.3,
      },
      {
        id: 18,
        title: "飞屋环游记",
        description: "温馨的冒险故事，老少皆宜",
        poster: "/vite.svg",
        rating: 9.1,
      },
      {
        id: 19,
        title: "疯狂动物城",
        description: "现代都市背景的动物世界，寓意深刻",
        poster: "/vite.svg",
        rating: 9.2,
      },
      {
        id: 20,
        title: "大话西游之大圣娶亲",
        description: "经典国产喜剧，爱情与成长的感悟",
        poster: "/vite.svg",
        rating: 9.2,
      },
    ]);

    // 轮播图显示的电影（前几部）
    const carouselMovies = ref(allMovies.value.slice(0, 5)); // 轮播图显示前5部电影

    // 当前显示的电影（只显示前8部，即两行）
    const displayedMovies = ref(allMovies.value.slice(0, 8));

    // 已使用的电影列表
    const usedMovies = ref([]);

    // 异步加载电影信息 - 优化版本，只更新显示的电影
    onMounted(async () => {
      // 初始化用户状态
      mainStore.initUser();

      // 只更新轮播图中的电影信息，避免过多请求
      for (let i = 0; i < carouselMovies.value.length; i++) {
        const movie = carouselMovies.value[i];
        try {
          const movieInfo = await getMovieInfo(movie.title);
          // 使用完整电影信息更新电影对象，但保留原始ID
          Object.assign(movie, { ...movieInfo, id: movie.id });
        } catch (error) {
          console.error(`更新轮播图电影 "${movie.title}" 信息失败:`, error);
        }
      }

      // 更新显示的电影信息
      for (let i = 0; i < displayedMovies.value.length; i++) {
        const movie = displayedMovies.value[i];
        try {
          const movieInfo = await getMovieInfo(movie.title);
          // 使用完整电影信息更新电影对象，但保留原始ID
          Object.assign(movie, { ...movieInfo, id: movie.id });
        } catch (error) {
          console.error(`更新显示电影 "${movie.title}" 信息失败:`, error);
        }
      }
    });

    // 图片加载失败时使用默认图片
    const useDefaultImage = (movie) => {
      console.log(`图片加载失败，使用默认图片: ${movie.poster}`);
      movie.poster = "/vite.svg";
    };

    const goToMovieDetail = (id) => {
      router.push(`/movie/${id}`);
    };

    // 换一批电影
    const changeMovies = () => {
      // 获取所有未显示的电影
      const allMovieIds = allMovies.value.map((movie) => movie.id);
      const displayedMovieIds = displayedMovies.value.map((movie) => movie.id);
      const remainingMovieIds = allMovieIds.filter(
        (id) =>
          !displayedMovieIds.includes(id) &&
          !usedMovies.value.some((used) => used.id === id)
      );

      // 如果剩余电影不足8部，需要重置已使用列表
      if (remainingMovieIds.length < 8) {
        // 将当前显示的电影加入到已使用列表
        usedMovies.value.push(...displayedMovies.value);

        // 从所有电影中选择未显示的电影作为剩余电影
        const remainingMovies = allMovies.value.filter(
          (movie) => !displayedMovieIds.includes(movie.id)
        );

        // 随机选择8部电影
        const shuffled = [...remainingMovies].sort(() => 0.5 - Math.random());
        displayedMovies.value = shuffled.slice(0, 8);
      } else {
        // 从剩余电影中选择8部
        const remainingMovies = allMovies.value.filter((movie) =>
          remainingMovieIds.includes(movie.id)
        );

        const shuffled = [...remainingMovies].sort(() => 0.5 - Math.random());
        displayedMovies.value = shuffled.slice(0, 8);
      }

      // 更新新电影的完整信息
      for (let i = 0; i < displayedMovies.value.length; i++) {
        const movie = displayedMovies.value[i];
        getMovieInfo(movie.title).then((movieInfo) => {
          // 使用完整电影信息更新电影对象，但保留原始ID
          Object.assign(movie, { ...movieInfo, id: movie.id });
        }).catch(error => {
          console.error(`更新新电影 "${movie.title}" 信息失败:`, error);
        });
      }
    };

    return {
      carouselMovies,
      displayedMovies,
      allMovies,
      goToMovieDetail,
      useDefaultImage,
      changeMovies,
    };
  },
};
</script>

<style scoped>
.home {
  width: 100%;
}

.el-carousel {
  margin-bottom: 40px;
}

.carousel-item {
  position: relative;
  cursor: pointer;
  border: 2px solid rgba(255, 255, 255, 0.2);
  border-radius: 8px;
  overflow: hidden;
  height: 400px;  /* 恢复为400px高度 */
}

.carousel-image {
  width: 100%;
  height: 100%;
  object-fit: contain;  /* 修改为contain，确保图片完整显示不被裁剪 */
  border-radius: 8px;
  background: rgba(255, 255, 255, 0);
}

.carousel-text {
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  background: rgba(97, 80, 81, 0.15);
  color: white;
  padding: 40px 20px 20px;
  border-radius: 0 0 8px 8px;
}

.carousel-text h2 {
  margin: 0 0 10px 0;
  font-size: 1.8em;
}

.content-section {
  max-width: 1200px;
  margin: 0 auto;
  padding: 20px;
}

.content-section h2 {
  text-align: center;
  margin-bottom: 30px;
  font-size: 1.8em;
}

.section-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 30px;
}

.change-button {
  background-color: #409eff;
  color: white;
  border: none;
  padding: 8px 16px;
  border-radius: 4px;
  cursor: pointer;
  font-size: 14px;
}

.change-button:hover {
  background-color: #66b1ff;
}

.movie-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr); /* 固定4列，显示两行共8部电影 */
  gap: 25px;
  padding: 10px;
}

.movie-card {
  cursor: pointer;
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
  transition: transform 0.3s ease;
  background: white;
}

.movie-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
}

.movie-card img {
  width: 100%;
  height: 300px;  /* 恢复为300px高度 */
  object-fit: contain;  /* 修改为contain，确保图片完整显示不被裁剪 */
}

.movie-card h3 {
  padding: 15px 10px 5px;
  margin: 0;
  font-size: 1.1em;
}

.movie-card p {
  padding: 0 10px 15px;
  margin: 0;
  color: #666;
}
</style>