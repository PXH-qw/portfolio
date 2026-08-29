package org.example.schoolsystem.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.example.schoolsystem.entity.Classes;
import org.example.schoolsystem.mapper.ClassesMapper;
import org.example.schoolsystem.service.ClassesService;
import org.springframework.stereotype.Service;

@Service
public class ClassesServiceImpl extends ServiceImpl<ClassesMapper, Classes> implements ClassesService {
}