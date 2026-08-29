// index.js
const weatherService = require('../../utils/weather.js');
const cacheManager = require('../../utils/cache.js');

Page({
  data: {
    cities: ['北京', '上海', '广州', '深圳', '杭州', '南京', '成都', '武汉', '西安', '重庆', '天津', '苏州', '肇庆'],
    cityCodes: {
      '北京': '101010100',
      '上海': '101020100',
      '广州': '101280101',
      '深圳': '101280601',
      '杭州': '101210101',
      '南京': '101190101',
      '成都': '101270101',
      '武汉': '101200101',
      '西安': '101110101',
      '重庆': '101040100',
      '天津': '101030100',
      '苏州': '101190401',
      '肇庆': '101280901'
    },
    // 天气图标映射
    weatherIcons: {
      '晴': '☀️',
      '多云': '☁️',
      '阴': '⛅',
      '小雨': '🌦️',
      '中雨': '🌧️',
      '大雨': '⛈️',
      '暴雨': '⛈️',
      '阵雨': '🌧️ ',
      '雷阵雨': '⛈️',
      '小雪': '🌨️',
      '中雪': '❄️',
      '大雪': '❄️',
      '暴雪': '❄️',
      '雾': '🌫️',
      '霾': '🌫️',
      '沙尘暴': '🌪️',
      'default': '🌈'
    },
    currentCityIndex: 0,
    currentCityName: '北京', // 添加当前城市名称
    currentWeather: null,
    forecast: [],
    loading: true
  },

  onLoad: function() {
    this.getWeatherData(this.data.cities[0]);
  },

  onCityChange: function(e) {
    const index = e.detail.value;
    this.setData({
      currentCityIndex: index,
      currentCityName: this.data.cities[index],
      loading: true  // 确保切换城市时显示加载状态
    });
    this.getWeatherData(this.data.cities[index]);
  },

  // 获取定位并获取天气数据
  getLocationAndWeather: function() {
    const that = this;
    
    // 首先获取位置权限
    wx.getSetting({
      success: function(res) {
        if (!res.authSetting['scope.userLocation']) {
          // 如果未授权，请求授权
          wx.authorize({
            scope: 'scope.userLocation',
            success: function() {
              that.getCurrentLocation();
            },
            fail: function() {
              // 如果用户拒绝授权，打开设置页面
              wx.showModal({
                title: '提示',
                content: '需要获取位置信息权限，请在设置中开启',
                showCancel: true,
                success: function(modalRes) {
                  if (modalRes.confirm) {
                    wx.openSetting({
                      success: function(settingRes) {
                        if (settingRes.authSetting['scope.userLocation']) {
                          that.getCurrentLocation();
                        }
                      }
                    });
                  }
                }
              });
            }
          });
        } else {
          // 如果已授权，直接获取位置
          that.getCurrentLocation();
        }
      }
    });
  },
  
  // 获取当前位置
  getCurrentLocation: function() {
    const that = this;
    
    wx.getLocation({
      type: 'gcj02',
      success: function(res) {
        // 使用腾讯地图API进行逆地理编码
        wx.request({
          url: `https://apis.map.qq.com/ws/geocoder/v1/?location=${res.latitude},${res.longitude}&key=J2JBZ-V3QWT-OKTXU-LEBYS-G7VB5-DKBTV&get_poi=1`,
          success: function(geoRes) {
            if(geoRes.data.status === 0) {
              const city = geoRes.data.result.address_component.city;
              // 去除城市名中的"市"字
              const cityName = city.replace(/市$/, '');
              
              // 检查是否在预设城市列表中
              const cityIndex = that.data.cities.indexOf(cityName);
              if(cityIndex !== -1) {
                // 如果在预设列表中，更新选择器索引
                that.setData({
                  currentCityIndex: cityIndex,
                  currentCityName: cityName,
                  loading: true
                });
                that.getWeatherData(cityName);
              } else {
                // 如果不在预设列表中，尝试通过和风天气API获取城市代码
                that.getCityCodeByName(cityName);
              }
            } else {
              wx.showToast({
                title: '获取城市信息失败',
                icon: 'none'
              });
              that.getWeatherData(that.data.cities[0]);
            }
          },
          fail: function() {
            wx.showToast({
              title: '获取城市信息失败',
              icon: 'none'
            });
            that.getWeatherData(that.data.cities[0]);
          }
        });
      },
      fail: function() {
        wx.showToast({
          title: '获取位置信息失败',
          icon: 'none'
        });
      }
    });
  },
  
  // 通过城市名获取城市代码
  getCityCodeByName: function(cityName) {
    // 使用和风天气API通过城市名获取城市代码
    this.setData({
      currentCityName: cityName,
      loading: true
    });
    
    // 使用和风天气的搜索API获取城市代码
    wx.request({
      url: 'https://nx4qbjpqbn.re.qweatherapi.com/v2/city/lookup',
      data: {
        location: cityName,
        key: 'b39a9224dc2141c1bc55a914cc1cce6e'
      },
      success: function(res) {
        if(res.statusCode === 200 && res.data.code === '200' && res.data.location && res.data.location.length > 0) {
          const cityCode = res.data.location[0].id;
          // 使用城市代码获取天气数据
          this.getWeatherDataByCode(cityCode, cityName);
        } else {
          wx.showToast({
            title: `定位城市 ${cityName} 暂不支持`,
            icon: 'none'
          });
          this.getWeatherData(this.data.cities[0]);
        }
      }.bind(this),
      fail: function() {
        wx.showToast({
            title: `定位城市 ${cityName} 暂不支持`,
            icon: 'none'
          });
        this.getWeatherData(this.data.cities[0]);
      }.bind(this)
    });
  },
  
  // 通过城市代码获取天气数据
  getWeatherDataByCode: function(cityCode, cityName) {
    const that = this;
    
    this.setData({ loading: true });
    
    // 先尝试从缓存中获取数据
    const cacheKey = `weather_${cityName}`;
    const cachedData = wx.getStorageSync(cacheKey);
    const currentTime = new Date().getTime();
    
    // 如果缓存数据存在且未过期（30分钟内），则使用缓存数据
    if (cachedData && (currentTime - cachedData.updateTime) < 30 * 60 * 1000) {
      // 添加最小加载时间以确保加载页面可见
      setTimeout(() => {
        this.setData({
          currentWeather: cachedData.currentWeather,
          forecast: cachedData.forecast,
          loading: false
        });
      }, 500); // 最小加载500ms
      return;
    }
    
    // 获取实时天气数据
    wx.request({
      url: 'https://nx4qbjpqbn.re.qweatherapi.com/v7/weather/now',
      data: {
        location: cityCode,
        key: 'b39a9224dc2141c1bc55a914cc1cce6e'
      },
      success: function(res) {
        if(res.statusCode === 200 && res.data.code === '200') {
          const nowWeather = res.data.now;
          const currentWeather = {
            temperature: nowWeather.temp,
            condition: nowWeather.text,
            humidity: nowWeather.humidity,
            windSpeed: nowWeather.windSpeed,
            pressure: nowWeather.pressure,
            icon: that.getWeatherIcon(nowWeather.text) // 添加天气图标
          };
          
          // 获取5天预报数据
          wx.request({
            url: 'https://nx4qbjpqbn.re.qweatherapi.com/v7/weather/7d',
            data: {
              location: cityCode,
              key: 'b39a9224dc2141c1bc55a914cc1cce6e'
            },
            success: function(forecastRes) {
              if(forecastRes.statusCode === 200 && forecastRes.data.code === '200') {
                const forecastData = forecastRes.data.daily;
                const forecast = [];
                const days = ['今天', '明天', '后天', '第四天', '第五天'];
                
                for (let i = 0; i < 5 && i < forecastData.length; i++) {
                  forecast.push({
                    day: days[i],
                    date: forecastData[i].fxDate.slice(5),
                    condition: forecastData[i].textDay,
                    high: forecastData[i].tempMax,
                    low: forecastData[i].tempMin,
                    icon: that.getWeatherIcon(forecastData[i].textDay) // 添加天气图标
                  });
                }
                setTimeout(() => {
                  that.setData({
                    currentWeather: currentWeather,
                    forecast: forecast,
                    loading: false
                  });
                }, 500); 
              } else {
                wx.showToast({
                  title: '获取预报数据失败',
                  icon: 'none'
                });
                that.getWeatherData(that.data.cities[0]);
              }
            },
            fail: function() {
              wx.showToast({
                title: '获取预报数据失败',
                icon: 'none'
              });
              that.getWeatherData(that.data.cities[0]);
            }
          });
        } else {
          wx.showToast({
            title: '获取实时天气失败',
            icon: 'none'
          });
          that.getWeatherData(that.data.cities[0]);
        }
      },
      fail: function() {
        wx.showToast({
          title: '获取实时天气失败',
          icon: 'none'
        });
        that.getWeatherData(that.data.cities[0]);
      }
    });
  },

  // 直接通过城市名获取天气数据
  getWeatherDataByCityNameDirect: function(cityName) {
    const that = this;
    
    // 尝试直接使用城市名获取天气数据
    wx.request({
      url: 'https://nx4qbjpqbn.re.qweatherapi.com/v7/weather/now',
      data: {
        location: cityName,
        key: 'b39a9224dc2141c1bc55a914cc1cce6e'
      },
      success: function(res) {
        if(res.statusCode === 200 && res.data.code === '200') {
          // 如果直接获取天气成功，就直接显示
          const nowWeather = res.data.now;
          const currentWeather = {
            temperature: nowWeather.temp,
            condition: nowWeather.text,
            humidity: nowWeather.humidity,
            windSpeed: nowWeather.windSpeed,
            pressure: nowWeather.pressure,
            icon: that.getWeatherIcon(nowWeather.text) // 添加天气图标
          };
          
          // 获取5天预报数据
          wx.request({
            url: 'https://nx4qbjpqbn.re.qweatherapi.com/v7/weather/7d',
            data: {
              location: cityName,
              key: 'b39a9224dc2141c1bc55a914cc1cce6e'
            },
            success: function(forecastRes) {
              if(forecastRes.statusCode === 200 && forecastRes.data.code === '200') {
                const forecastData = forecastRes.data.daily;
                const forecast = [];
                const days = ['今天', '明天', '后天', '第四天', '第五天'];
                
                for (let i = 0; i < 5 && i < forecastData.length; i++) {
                  forecast.push({
                    day: days[i],
                    date: forecastData[i].fxDate.slice(5),
                    condition: forecastData[i].textDay,
                    high: forecastData[i].tempMax,
                    low: forecastData[i].tempMin,
                    icon: that.getWeatherIcon(forecastData[i].textDay) // 添加天气图标
                  });
                }
                
                // 添加最小加载时间以确保加载页面可见
                setTimeout(() => {
                  that.setData({
                    currentWeather: currentWeather,
                    forecast: forecast,
                    loading: false
                  });
                }, 500); // 最小加载500ms
              } else {
                wx.showToast({
                  title: '获取预报数据失败',
                  icon: 'none'
                });
                that.getWeatherData(that.data.cities[0]);
              }
            },
            fail: function() {
              wx.showToast({
                title: '获取预报数据失败',
                icon: 'none'
              });
              that.getWeatherData(that.data.cities[0]);
            }
          });
        } else {
          wx.showToast({
            title: '未找到城市数据',
            icon: 'none'
          });
          that.getWeatherData(that.data.cities[0]);
        }
      },
      fail: function() {
        wx.showToast({
          title: '获取天气数据失败',
          icon: 'none'
        });
        that.getWeatherData(that.data.cities[0]);
      }
    });
  },

  // 获取天气数据（通过城市名）
  getWeatherData: function(city) {
    const that = this;
    const cityCode = this.data.cityCodes[city];
    
    this.setData({ loading: true });
    
    // 先尝试从缓存中获取数据
    const cacheKey = `weather_${city}`;
    const cachedData = wx.getStorageSync(cacheKey);
    const currentTime = new Date().getTime();
    
    // 如果缓存数据存在且未过期（30分钟内），则使用缓存数据
    if (cachedData && (currentTime - cachedData.updateTime) < 30 * 60 * 1000) {
      // 添加最小加载时间以确保加载页面可见
      setTimeout(() => {
        this.setData({
          currentWeather: cachedData.currentWeather,
          forecast: cachedData.forecast,
          loading: false
        });
      }, 500); // 最小加载500ms
      return;
    }
    
    // 获取实时天气数据
    wx.request({
      url: 'https://nx4qbjpqbn.re.qweatherapi.com/v7/weather/now',
      data: {
        location: cityCode,
        key: 'b39a9224dc2141c1bc55a914cc1cce6e'
      },
      success: function(res) {
        if(res.statusCode === 200 && res.data.code === '200') {
          const nowWeather = res.data.now;
          const currentWeather = {
            temperature: nowWeather.temp,
            condition: nowWeather.text,
            humidity: nowWeather.humidity,
            windSpeed: nowWeather.windSpeed,
            pressure: nowWeather.pressure,
            icon: that.getWeatherIcon(nowWeather.text) // 添加天气图标
          };
          
          // 获取5天预报数据
          wx.request({
            url: 'https://nx4qbjpqbn.re.qweatherapi.com/v7/weather/7d',
            data: {
              location: cityCode,
              key: 'b39a9224dc2141c1bc55a914cc1cce6e'
            },
            success: function(forecastRes) {
              const forecastData = forecastRes.data.daily;
              const forecast = [];
              const days = ['今天', '明天', '后天', '第四天', '第五天'];
              
              for (let i = 0; i < 5 && i < forecastData.length; i++) {
                forecast.push({
                  day: days[i],
                  date: forecastData[i].fxDate.slice(5),
                  condition: forecastData[i].textDay,
                  high: forecastData[i].tempMax,
                  low: forecastData[i].tempMin,
                  icon: that.getWeatherIcon(forecastData[i].textDay) // 添加天气图标
                });
              }
              
              // 添加最小加载时间以确保加载页面可见
              setTimeout(() => {
                that.setData({
                  currentWeather: currentWeather,
                  forecast: forecast,
                  loading: false
                });
              }, 500); // 最小加载500ms
            },
            fail: function() {
              wx.showToast({
                title: '获取预报数据失败',
                icon: 'none'
              });
              that.getWeatherData(that.data.cities[0]);
            }
          });
        } else {
          wx.showToast({
            title: '获取实时天气失败',
            icon: 'none'
          });
          that.getWeatherData(that.data.cities[0]);
        }
      },
      fail: function() {
        console.error(`${city}天气API错误`);
        that.handleApiError();
      }
    });
  },
  
  // 获取天气图标
  getWeatherIcon: function(condition) {
    const icons = this.data.weatherIcons;
    return icons[condition] || icons['default'];
  },
  
  clearCache: function() {
    wx.showModal({
      title: '清除缓存',
      content: '确定要清除所有天气数据缓存吗？',
      success: function(res) {
        if (res.confirm) {
          cacheManager.clearWeatherCache(this.data.cities);
          wx.showToast({
            title: '缓存已清除',
            icon: 'success'
          });
          this.getWeatherData(this.data.cities[this.data.currentCityIndex]);
        }
      }.bind(this)
    });
  },
  
  // 跳转到关于页面
  navigateToAbout: function() {
    wx.navigateTo({
      url: '/pages/about/about'
    });
  },
  
  handleApiError: function() {
    wx.showToast({
      title: '获取天气数据失败，使用演示数据',
      icon: 'none'
    });
    
    const that = this;
    setTimeout(function() {
      const currentWeather = {
        temperature: Math.floor(Math.random() * 15) + 15,
        condition: ['晴', '多云', '阴', '小雨', '中雨'][Math.floor(Math.random() * 5)],
        humidity: Math.floor(Math.random() * 40) + 50,
        windSpeed: (Math.random() * 10).toFixed(1),
        pressure: Math.floor(Math.random() * 50) + 1000
      };
      
      // 添加天气图标
      currentWeather.icon = this.getWeatherIcon(currentWeather.condition);

      const forecast = [];
      const days = ['今天', '明天', '后天', '周四', '周五'];
      for (let i = 0; i < 5; i++) {
        const condition = ['晴', '多云', '阴', '小雨', '中雨'][Math.floor(Math.random() * 5)];
        forecast.push({
          day: days[i],
          date: `${new Date().getMonth() + 1}月${new Date().getDate() + i}日`,
          condition: condition,
          high: Math.floor(Math.random() * 10) + 25,
          low: Math.floor(Math.random() * 10) + 15,
          icon: this.getWeatherIcon(condition) // 添加天气图标
        });
      }

      that.setData({
        currentWeather: currentWeather,
        forecast: forecast,
        loading: false
      });
    }.bind(this), 800);
  },

  onShareAppMessage: function() {
    return {
      title: `【${this.data.currentCityName}】天气预报`,
      path: '/pages/index/index'
    };
  },

  onShareTimeline: function() {
    return {
      title: `【${this.data.currentCityName}】天气预报`
    };
  }
});