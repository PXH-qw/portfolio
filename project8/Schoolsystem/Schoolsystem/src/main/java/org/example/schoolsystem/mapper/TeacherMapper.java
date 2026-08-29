package org.example.schoolsystem.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.example.schoolsystem.entity.Teacher;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface TeacherMapper extends BaseMapper<Teacher> {
}