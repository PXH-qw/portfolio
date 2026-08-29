/**
 * 缓存管理工具
 */

function clearWeatherCache(cities) {
  try {
    cities.forEach(city => {
      const cacheKey = `weather_${city}`;
      wx.removeStorageSync(cacheKey);
    });
  } catch (e) {
    console.error('清除缓存时出错:', e);
  }
}

function clearAllCache() {
  try {
    wx.clearStorageSync();
  } catch (e) {
    console.error('清除所有缓存时出错:', e);
  }
}

module.exports = {
  clearWeatherCache,
  clearAllCache
};