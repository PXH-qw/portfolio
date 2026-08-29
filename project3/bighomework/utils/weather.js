/**
 * 天气API服务模块
 */

const CONFIG = {
  KEY: 'b39a9224dc2141c1bc55a914cc1cce6e',
  HOST: 'https://nx4qbjpqbn.re.qweatherapi.com'
};

function getCurrentWeather(cityCode) {
  return new Promise((resolve, reject) => {
    wx.request({
      url: `${CONFIG.HOST}/v7/weather/now`,
      data: {
        location: cityCode,
        key: CONFIG.KEY
      },
      success(res) {
        if (res.statusCode === 200 && res.data.code === '200') {
          resolve(res.data);
        } else {
          reject(res);
        }
      },
      fail(err) {
        reject(err);
      }
    });
  });
}

function getWeatherForecast(cityCode) {
  return new Promise((resolve, reject) => {
    wx.request({
      url: `${CONFIG.HOST}/v7/weather/7d`,
      data: {
        location: cityCode,
        key: CONFIG.KEY
      },
      success(res) {
        if (res.statusCode === 200 && res.data.code === '200') {
          resolve(res.data);
        } else {
          reject(res);
        }
      },
      fail(err) {
        reject(err);
      }
    });
  });
}

module.exports = {
  getCurrentWeather,
  getWeatherForecast
};