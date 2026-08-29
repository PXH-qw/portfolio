package org.example.schoolsystem.controller;

import org.example.schoolsystem.entity.Teacher;
import org.example.schoolsystem.service.TeacherService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/teacher")
public class TeacherController {

    @Autowired
    private TeacherService teacherService;

    @GetMapping("/list")
    public List<Teacher> getAllTeachers() {
        return teacherService.list();
    }

    @PostMapping("/add")
    public boolean addTeacher(@RequestBody Teacher teacher) {
        return teacherService.save(teacher);
    }

    @PutMapping("/update")
    public boolean updateTeacher(@RequestBody Teacher teacher) {
        return teacherService.updateById(teacher);
    }

    @DeleteMapping("/delete/{id}")
    public boolean deleteTeacher(@PathVariable Integer id) {
        return teacherService.removeById(id);
    }
}