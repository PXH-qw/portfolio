Page({
  data: {
    appInfo: {
      name: '天气预报小程序',
      version: '1.0.0',
      description: '提供准确的城市天气信息和未来5天预报',
      developer: '小团队团队',
      contact: '四人小团队'
    }
  },

  onLoad: function (options) {
    // 页面加载时的初始化逻辑
  },
  
  onShareAppMessage: function() {
    return {
      title: '分享天气小程序',
      path: '/pages/index/index'
    };
  }
})