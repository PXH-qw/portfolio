package org.example.schoolsystem.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

@Data
@TableName("com")
public class Com {
    @TableId(type = IdType.AUTO)
    private Integer comid;
    private String username;
    private String classname;
    private String comask;
    private Date asktime;
    private String comrepl;
    private Date repltime;
    private String replname;
}