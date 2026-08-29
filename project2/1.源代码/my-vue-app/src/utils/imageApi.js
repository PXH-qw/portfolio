// 图片API工具函数，用于获取电影相关图片
// 使用猫眼风格的电影数据来获取相关图片

import { searchMovieData } from './movieApi';

// 搜索电影相关图片的函数（使用猫眼风格数据）
export const searchMovieImage = async (movieTitle) => {
  try {
    // 使用电影API模拟工具获取电影数据
    const movieData = await searchMovieData(movieTitle);
    return movieData.poster;
  } catch (error) {
    console.error(`获取 "${movieTitle}" 的图片时出错:`, error);
    // 出错时返回默认图片
    return '/vite.svg';
  }
};

// 获取完整的电影信息（包括图片、评分等）
export const getMovieInfo = async (movieTitle) => {
  try {
    const movieData = await searchMovieData(movieTitle);
    return movieData;
  } catch (error) {
    console.error(`获取 "${movieTitle}" 的电影信息时出错:`, error);
    return {
      id: 'default',
      title: movieTitle,
      poster: '/vite.svg',
      rating: 0,
      year: '未知',
      genres: ['未知'],
      description: '暂无描述'
    };
  }
};

// 从多个来源获取图片的函数
export const getMovieImage = async (movieTitle) => {
  try {
    const movieData = await searchMovieData(movieTitle);
    return movieData.poster;
  } catch (error) {
    return '/vite.svg';
  }
};

// 获取默认图片的函数
export const getDefaultImage = () => {
  return '/vite.svg';
};