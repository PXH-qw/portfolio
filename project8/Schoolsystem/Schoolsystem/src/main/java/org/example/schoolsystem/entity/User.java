package org.example.schoolsystem.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("user")
public class User {
    @TableId(type = IdType.AUTO)
    private Integer uid;
    private String username;
    private String userpassword;
    private String usersex;
    private String userno;
    private String userdescript;
    @TableField("class_id")
    private Integer classId; // 对应数据库中的 class_id 字段 // 对应数据库中的 class_id 字段
    private String upic;
    private Integer youxiuok;
    private Integer checkedok;
    private String classname;
}