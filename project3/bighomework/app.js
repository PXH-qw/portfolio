App({
  onLaunch() {
    // 展示本地存储能力
    const logs = wx.getStorageSync('logs') || []
    logs.unshift(Date.now())
    wx.setStorageSync('logs', logs)

    // 检查网络状态
    wx.getNetworkType({
      success: function(res) {
        const networkType = res.networkType 
        if (networkType === 'none') {
          wx.showToast({
            title: '当前无网络连接',
            icon: 'none'
          })
        }
      }
    })
  },
  
  globalData: {
    userInfo: null
  }
})