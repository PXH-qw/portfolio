package org.example.schoolsystem.controller;

import org.example.schoolsystem.entity.Test;
import org.example.schoolsystem.service.TestService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/test")
public class TestController {

    @Autowired
    private TestService testService;

    @GetMapping("/list")
    public List<Test> getAllTests() {
        return testService.list();
    }

    @PostMapping("/add")
    public boolean addTest(@RequestBody Test test) {
        return testService.save(test);
    }

    @PutMapping("/update")
    public boolean updateTest(@RequestBody Test test) {
        return testService.updateById(test);
    }

    @DeleteMapping("/delete/{id}")
    public boolean deleteTest(@PathVariable Integer id) {
        return testService.removeById(id);
    }
}