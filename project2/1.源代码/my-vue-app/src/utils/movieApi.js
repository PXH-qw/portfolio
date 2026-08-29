// 电影API工具函数，用于获取电影相关数据
// 使用 TMDb (The Movie Database) API 获取真实电影信息
import { getBestMatchImage } from "./imageMatcher";

// TMDb API 密钥 (使用用户提供的密钥)
const TMDB_API_KEY = 'cd5eb80ca124531eebe7f8a0b3ce8c0a';
// TMDb API 基础URL
const TMDB_BASE_URL = 'https://api.themoviedb.org/3';

// 搜索电影信息的函数（使用 TMDb API）
export const searchMovieData = async (movieTitle) => {
  try {
    console.log(`正在通过 TMDb API 搜索电影: ${movieTitle}`);

    // 构造搜索请求的URL
    const searchUrl = `${TMDB_BASE_URL}/search/movie?api_key=${TMDB_API_KEY}&query=${encodeURIComponent(movieTitle)}&language=zh-CN`;

    // 发起网络请求
    const response = await fetch(searchUrl);

    // 检查响应状态
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }

    const data = await response.json();

    // 检查是否有搜索结果
    if (!data.results || data.results.length === 0) {
      console.log(`未找到关于 "${movieTitle}" 的电影信息`);
      // 如果没有结果，尝试使用 getBestMatchImage 作为后备方案
      const posterUrl = await getBestMatchImage(movieTitle, ["剧情"]);
      return {
        id: Date.now().toString(),
        title: movieTitle,
        poster: posterUrl,
        rating: 0,
        year: "未知",
        genres: ["未知"],
        description: "暂无描述",
      };
    }

    // 取第一个最匹配的结果
    const movie = data.results[0];

    // 格式化数据以匹配应用所需结构
    const formattedMovie = {
      id: movie.id.toString(),
      title: movie.title,
      poster: movie.poster_path ? `https://image.tmdb.org/t/p/w500${movie.poster_path}` : await getBestMatchImage(movieTitle, movie.genre_ids.map(id => genreMap[id] || "未知")),
      rating: movie.vote_average.toFixed(1),
      year: movie.release_date ? movie.release_date.split('-')[0] : "未知",
      genres: movie.genre_ids.map(id => genreMap[id] || "未知"),
      description: movie.overview || `关于${movie.title}的精彩电影`,
    };

    return formattedMovie;

  } catch (error) {
    console.error(`通过 TMDb API 获取 "${movieTitle}" 的电影信息时出错:`, error);
    
    // 出错时，降级使用智能图片匹配
    try {
      const posterUrl = await getBestMatchImage(movieTitle, ["剧情"]);
      return {
        id: "fallback",
        title: movieTitle,
        poster: posterUrl,
        rating: 0,
        year: "未知",
        genres: ["未知"],
        description: "获取信息失败，暂无描述",
      };
    } catch (fallbackError) {
      console.error(`降级方案也失败了:`, fallbackError);
      return {
        id: "default",
        title: movieTitle,
        poster: "/vite.svg",
        rating: 0,
        year: "未知",
        genres: ["未知"],
        description: "暂无描述",
      };
    }
  }
};

// TMDb 类型ID到中文名称的映射表 (简化版)
const genreMap = {
  28: "动作",
  12: "冒险",
  16: "动画",
  35: "喜剧",
  80: "犯罪",
  99: "纪录",
  18: "剧情",
  10751: "家庭",
  14: "奇幻",
  36: "历史",
  27: "恐怖",
  10402: "音乐",
  9648: "悬疑",
  10749: "爱情",
  878: "科幻",
  10770: "电视电影",
  53: "惊悚",
  10752: "战争",
  37: "西部"
};

// 获取电影详情的函数（使用 TMDb API）
export const getMovieDetail = async (movieId) => {
  try {
    console.log(`正在通过 TMDb API 获取电影详情: ${movieId}`);
    
    const detailUrl = `${TMDB_BASE_URL}/movie/${movieId}?api_key=${TMDB_API_KEY}&language=zh-CN&append_to_response=credits`;
    const response = await fetch(detailUrl);
    
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }
    
    const data = await response.json();
    
    return {
      id: data.id,
      boxOffice: data.revenue ? `${(data.revenue / 1e8).toFixed(1)}亿` : "未知",
      duration: data.runtime ? `${data.runtime}分钟` : "未知",
      releaseDate: data.release_date || "未知",
      actors: data.credits?.cast.slice(0, 5).map(actor => actor.name) || ["暂无演员信息"],
      director: data.credits?.crew.find(person => person.job === 'Director')?.name || "未知",
      directorBiography: "导演简介未知",
      directorProfilePath: null,
    };
  } catch (error) {
    console.error(`获取电影 "${movieId}" 详情失败:`, error);
    // 返回模拟数据作为降级方案
    return {
      id: movieId,
      boxOffice: "未知",
      duration: "未知",
      releaseDate: "未知",
      actors: ["暂无演员信息"],
      director: "未知",
      directorBiography: "导演简介未知",
      directorProfilePath: null,
    };
  }
};