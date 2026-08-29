const adminMiddleware = (req, res, next) => {
  // 检查用户是否已认证
  if (!req.user) {
    return res.status(401).json({ message: '需要登录' });
  }
  
  // 检查用户角色是否为管理员
  if (req.user.role !== '管理员') {
    return res.status(403).json({ message: '需要管理员权限' });
  }
  
  next();
};

module.exports = adminMiddleware;