package org.example.schoolsystem.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.example.schoolsystem.entity.User;
import org.example.schoolsystem.mapper.UserMapper;
import org.example.schoolsystem.service.UserService;
import org.springframework.stereotype.Service;

@Service
public class UserServiceImpl extends ServiceImpl<UserMapper, User> implements UserService {
}