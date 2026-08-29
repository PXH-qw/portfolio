package org.example.schoolsystem.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.example.schoolsystem.entity.News;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface NewsMapper extends BaseMapper<News> {
}