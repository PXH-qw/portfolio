package org.example.schoolsystem.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

@Data
@TableName("teacher")
public class Teacher {
    @TableId(type = IdType.AUTO)
    private Integer tid;
    private String tname;
    private String tpassword;
    private Date tdate;
    private String tpic; // 教师照片
    private String tdescript;
    private String tno; // 教师编号
}