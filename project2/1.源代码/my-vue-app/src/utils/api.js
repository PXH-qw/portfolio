// 模拟API请求
// 在实际项目中，这里会调用真实的后端API

// 模拟延迟
const sleep = (ms) => new Promise(resolve => setTimeout(resolve, ms));

// 获取电影列表
export const getMovies = async () => {
  // 模拟API请求延迟
  await sleep(500);
  
  // 模拟电影数据
  return [
    {
      id: 1,
      title: '阿凡达：水之道',
      year: 2022,
      rating: 8.5,
      genre: ['科幻', '冒险', '动作'],
      poster: 'https://via.placeholder.com/300x450/eee/333?text=Avatar',
      description: '科幻巨制续作，视觉效果震撼'
    },
    {
      id: 2,
      title: '泰坦尼克号',
      year: 1997,
      rating: 9.4,
      genre: ['爱情', '灾难', '剧情'],
      poster: 'https://via.placeholder.com/300x450/eee/333?text=Titanic',
      description: '经典爱情电影，感人至深'
    },
    {
      id: 3,
      title: '复仇者联盟：终局之战',
      year: 2019,
      rating: 8.9,
      genre: ['科幻', '动作', '冒险'],
      poster: 'https://via.placeholder.com/300x450/eee/333?text=Avengers',
      description: '漫威超级英雄史诗终章'
    },
    {
      id: 4,
      title: '流浪地球',
      year: 2019,
      rating: 8.1,
      genre: ['科幻', '灾难'],
      poster: 'https://via.placeholder.com/300x450/eee/333?text=The+Wandering+Earth',
      description: '中国科幻电影里程碑'
    }
  ];
};

// 获取电影详情
export const getMovieById = async (id) => {
  await sleep(300);
  
  const movies = await getMovies();
  return movies.find(movie => movie.id == id);
};

// 提交评论
export const postComment = async (movieId, content, author) => {
  await sleep(400);
  
  // 在实际应用中，这里会向服务器发送POST请求
  // 这里我们只是模拟返回一个评论对象
  return {
    id: Date.now(),
    movieId,
    content,
    author,
    createdAt: new Date().toISOString()
  };
};

// 用户登录
export const login = async (username, password) => {
  await sleep(600);
  
  // 在实际应用中，这里会向服务器发送登录请求
  // 这里我们只是模拟返回用户信息
  if (username && password) {
    return {
      id: 1,
      username,
      email: `${username}@example.com`
    };
  }
  
  return null;
};

// 用户注册
export const register = async (username, email, password) => {
  await sleep(800);
  
  // 在实际应用中，这里会向服务器发送注册请求
  // 这里我们只是模拟返回结果
  if (username && email && password) {
    return {
      id: Date.now(),
      username,
      email
    };
  }
  
  return null;
};