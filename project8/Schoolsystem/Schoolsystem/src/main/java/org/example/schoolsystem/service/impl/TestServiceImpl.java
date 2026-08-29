package org.example.schoolsystem.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.example.schoolsystem.entity.Test;
import org.example.schoolsystem.mapper.TestMapper;
import org.example.schoolsystem.service.TestService;
import org.springframework.stereotype.Service;

@Service
public class TestServiceImpl extends ServiceImpl<TestMapper, Test> implements TestService {
}