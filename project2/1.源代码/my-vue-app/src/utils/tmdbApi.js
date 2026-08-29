// TMDb API工具函数，用于获取电影相关数据
// 使用TMDb API获取真实的电影海报

// TMDb API的URL
const TMDB_BASE_URL = 'https://api.themoviedb.org/3';
const TMDB_IMAGE_BASE_URL = 'https://image.tmdb.org/t/p/w500';

// 使用您提供的TMDb API密钥和访问令牌
const API_KEY = 'cd5eb80ca124531eebe7f8a0b3ce8c0a';
const ACCESS_TOKEN = 'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJjZDVlYjgwY2ExMjQ1MzFlZWJlN2Y4YTBiM2NlOGMwYSIsIm5iZiI6MTc2NjM4ODUzNy40NTcsInN1YiI6IjY5NDhmMzM5MDU0Nzg4NTBlMjJmYzEzOSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.liZ22-AxfCP6rasHvhjHLR4vyKVBt5NzXE2Xgcy2xV8';

// 搜索电影信息的函数
export const searchMovieOnTmdb = async (movieTitle) => {
  try {
    // 构建搜索URL，使用访问令牌认证
    const searchUrl = `${TMDB_BASE_URL}/search/movie?api_key=${API_KEY}&query=${encodeURIComponent(movieTitle)}`;
    
    // 使用访问令牌进行认证的请求头
    const response = await fetch(searchUrl, {
      headers: {
        'Authorization': `Bearer ${ACCESS_TOKEN}`,
        'Content-Type': 'application/json'
      }
    });
    const data = await response.json();
    
    if (data.results && data.results.length > 0) {
      // 返回第一个匹配结果
      return data.results[0];
    }
    
    return null;
  } catch (error) {
    console.error(`搜索TMDb电影 "${movieTitle}" 时出错:`, error);
    return null;
  }
};

// 获取电影海报URL的函数
export const getTmdbPosterUrl = (posterPath) => {
  if (!posterPath) return null;
  return `${TMDB_IMAGE_BASE_URL}${posterPath}`;
};

// 获取电影信息的函数
export const getMovieInfoFromTmdb = async (movieTitle) => {
  try {
    const movieData = await searchMovieOnTmdb(movieTitle);
    
    if (movieData) {
      return {
        poster: getTmdbPosterUrl(movieData.poster_path),
        title: movieData.title,
        description: movieData.overview,
        rating: movieData.vote_average,
        year: movieData.release_date ? new Date(movieData.release_date).getFullYear() : '未知',
      };
    }
    
    return null;
  } catch (error) {
    console.error(`获取TMDb电影 "${movieTitle}" 信息时出错:`, error);
    return null;
  }
};