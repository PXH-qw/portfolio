package org.example.schoolsystem;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

@SpringBootApplication
@MapperScan("org.example.schoolsystem.mapper")
public class SchoolsystemApplication extends SpringBootServletInitializer {

    public static void main(String[] args) {
        SpringApplication.run(SchoolsystemApplication.class, args);
    }

}
