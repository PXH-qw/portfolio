package org.example.schoolsystem.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.example.schoolsystem.entity.Experiment;
import org.example.schoolsystem.mapper.ExperimentMapper;
import org.example.schoolsystem.service.ExperimentService;
import org.springframework.stereotype.Service;

@Service
public class ExperimentServiceImpl extends ServiceImpl<ExperimentMapper, Experiment> implements ExperimentService {
}