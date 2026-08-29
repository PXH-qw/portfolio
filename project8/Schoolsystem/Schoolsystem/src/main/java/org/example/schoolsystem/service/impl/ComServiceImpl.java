package org.example.schoolsystem.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.example.schoolsystem.entity.Com;
import org.example.schoolsystem.mapper.ComMapper;
import org.example.schoolsystem.service.ComService;
import org.springframework.stereotype.Service;

@Service
public class ComServiceImpl extends ServiceImpl<ComMapper, Com> implements ComService {
}