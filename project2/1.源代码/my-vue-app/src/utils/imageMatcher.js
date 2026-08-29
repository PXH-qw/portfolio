// TMDb API 配置
const TMDB_API_KEY = 'cd5eb80ca124531eebe7f8a0b3ce8c0a'; // 替换为你的TMDb API密钥
const TMDB_ACCESS_TOKEN = 'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJjZDVlYjgwY2ExMjQ1MzFlZWJlN2Y4YTBiM2NlOGMwYSIsIm5iZiI6MTc2NjM4ODUzNy40NTcsInN1YiI6IjY5NDhmMzM5MDU0Nzg4NTBlMjJmYzEzOSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.liZ22-AxfCP6rasHvhjHLR4vyKVBt5NzXE2Xgcy2xV8';
const TMDB_BASE_URL = 'https://api.themoviedb.org/3';
const TMDB_IMAGE_BASE_URL = 'https://image.tmdb.org/t/p';

// 搜索电影
export const searchMovie = async (query) => {
  try {
    const response = await fetch(
      `${TMDB_BASE_URL}/search/movie?api_key=${TMDB_API_KEY}&query=${encodeURIComponent(query)}&language=zh-CN`,
      {
        headers: {
          'Authorization': `Bearer ${TMDB_ACCESS_TOKEN}`,
          'Content-Type': 'application/json'
        }
      }
    );
    
    if (!response.ok) {
      throw new Error(`TMDb API error: ${response.status}`);
    }
    
    const data = await response.json();
    return data.results || [];
  } catch (error) {
    console.error('搜索电影时出错:', error);
    return [];
  }
};

// 获取电影详情
export const getMovieDetails = async (movieId) => {
  try {
    const response = await fetch(
      `${TMDB_BASE_URL}/movie/${movieId}?api_key=${TMDB_API_KEY}&language=zh-CN`,
      {
        headers: {
          'Authorization': `Bearer ${TMDB_ACCESS_TOKEN}`,
          'Content-Type': 'application/json'
        }
      }
    );
    
    if (!response.ok) {
      throw new Error(`TMDb API error: ${response.status}`);
    }
    
    return await response.json();
  } catch (error) {
    console.error('获取电影详情时出错:', error);
    return null;
  }
};

// 从TMDb获取电影信息（包括海报）
export const getMovieInfoFromTmdb = async (movieTitle) => {
  try {
    // 首先搜索电影
    const searchResults = await searchMovie(movieTitle);
    
    if (!searchResults || searchResults.length === 0) {
      console.log(`在TMDb中未找到 "${movieTitle}" 相关的电影`);
      return null;
    }
    
    // 获取最匹配的电影结果
    const movie = searchResults[0];
    
    // 如果没有海报，则返回null
    if (!movie.poster_path) {
      console.log(`电影 "${movie.title}" 没有海报`);
      return null;
    }
    
    // 返回电影信息，包含完整的海报URL
    return {
      id: movie.id,
      title: movie.title,
      poster: `${TMDB_IMAGE_BASE_URL}/w500${movie.poster_path}`,
      backdrop: movie.backdrop_path ? `${TMDB_IMAGE_BASE_URL}/w780${movie.backdrop_path}` : null,
      overview: movie.overview,
      releaseDate: movie.release_date,
      popularity: movie.popularity
    };
  } catch (error) {
    console.error(`获取TMDb电影信息时出错:`, error);
    return null;
  }
};

// 常见电影关键词到图片类型的映射
const genreToImageType = {
  科幻: "sci-fi",
  动作: "action",
  冒险: "adventure",
  爱情: "romance",
  剧情: "drama",
  灾难: "disaster",
  动画: "animation",
  喜剧: "comedy",
  恐怖: "horror",
  悬疑: "mystery",
  战争: "war",
  历史: "history",
  传记: "biography",
  音乐: "music",
  歌舞: "musical",
};

// 根据电影标题和类型生成更精确的图片搜索关键词
export const generateImageSearchKeywords = (title, genres = []) => {
  // 移除常见的中文电影后缀词
  let cleanTitle = title.replace(
    /(电影|高清|HD|BD|在线观看|免费观看|完整版|国语|粤语|中字|韩语|日语|英语|双语)$/g,
    ""
  );

  // 转换类型为英文关键词
  const genreKeywords = genres
    .map((genre) => genreToImageType[genre] || "")
    .filter(Boolean);

  // 生成搜索关键词
  const keywords = [
    cleanTitle,
    ...genreKeywords,
    "movie",
    "poster",
    "film",
  ].filter(Boolean);

  return keywords.join(",");
};

// 计算字符串的哈希值，用于确保相同标题总是返回相同的图片
const getStringHash = (str) => {
  let hash = 0;
  for (let i = 0; i < str.length; i++) {
    const char = str.charCodeAt(i);
    hash = (hash << 5) - hash + char;
    hash |= 0; // 转换为32位整数
  }
  return Math.abs(hash); // 确保是正数
};

// 根据电影信息获取最佳匹配图片
export const getBestMatchImage = async (movieTitle, genres = []) => {
  try {
    // 生成搜索关键词
    const keywords = generateImageSearchKeywords(movieTitle, genres);

    // 使用哈希值来生成固定的查询参数，确保相同电影总是获取相同图片
    const hashValue = getStringHash(movieTitle);
    
    // 首先尝试从TMDb获取真实的电影海报
    const tmdbResult = await getMovieInfoFromTmdb(movieTitle);
    
    if (tmdbResult && tmdbResult.poster) {
      console.log(`从TMDb获取到 "${movieTitle}" 的海报: ${tmdbResult.poster}`);
      return tmdbResult.poster;
    }
    
    console.log(`TMDb未找到 "${movieTitle}" 的海报，使用替代方案`);
    
    // 如果TMDb没有找到，使用替代方案
    
    // 使用Picsum.photos作为替代方案，使用哈希值确保相同电影始终返回相同图片
    const imageUrl = `https://picsum.photos/seed/${hashValue}/600/400`;
    
    return imageUrl;
  } catch (error) {
    console.error(`为 "${movieTitle}" 生成图片时出错:`, error);
    
    // 出错时使用替代方案
    try {
      const hashValue = getStringHash(movieTitle);
      return `https://picsum.photos/seed/${hashValue}/600/400`;
    } catch (fallbackError) {
      console.error(`替代方案也失败:`, fallbackError);
      // 最终返回默认图片
      return "/vite.svg";
    }
  }
};

// 根据电影标题获取图片的替代方案
export const getAlternativeImage = (movieTitle) => {
  // 创建一个基于电影标题的确定性URL，使用哈希值确保同一电影始终返回相同图片
  const hashValue = getStringHash(movieTitle);
  
  // 使用Picsum.photos作为替代方案，这是一个提供稳定图片的API
  // 使用哈希值作为种子，确保同一电影总是获取相同的图片
  return `https://picsum.photos/seed/${hashValue}/600/400`;
};

// 根据电影标题获取豆瓣风格的图片URL
export const getDoubanStyleImage = (movieTitle) => {
  // 使用替代方案，不再依赖豆瓣
  return getAlternativeImage(movieTitle);
};