package org.example.schoolsystem.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.example.schoolsystem.entity.Course;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface CourseMapper extends BaseMapper<Course> {
}