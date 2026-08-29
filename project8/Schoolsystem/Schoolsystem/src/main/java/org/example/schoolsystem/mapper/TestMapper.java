package org.example.schoolsystem.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.example.schoolsystem.entity.Test;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface TestMapper extends BaseMapper<Test> {
}