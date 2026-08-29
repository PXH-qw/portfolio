package org.example.schoolsystem.controller;

import org.example.schoolsystem.entity.Classes;
import org.example.schoolsystem.entity.Com;
import org.example.schoolsystem.entity.Experiment;
import org.example.schoolsystem.entity.News;
import org.example.schoolsystem.entity.Test;
import org.example.schoolsystem.entity.User;
import org.example.schoolsystem.service.ClassesService;
import org.example.schoolsystem.service.ComService;
import org.example.schoolsystem.service.ExperimentService;
import org.example.schoolsystem.service.NewsService;
import org.example.schoolsystem.service.TestService;
import org.example.schoolsystem.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.Date;
import java.util.List;

@Controller
@RequestMapping("/student")
public class StudentController {

    @Autowired
    private TestService testService;

    @Autowired
    private NewsService newsService;

    @Autowired
    private ComService comService;

    @Autowired
    private UserService userService;
    
    @Autowired
    private ClassesService classesService;
    
    @Autowired
    private ExperimentService experimentService;

    // 学生仪表板
    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        User student = (User) session.getAttribute("user");
        if (student == null) {
            return "redirect:/login";
        }
        model.addAttribute("user", student);
        return "student/dashboard";
    }

    // 浏览课程信息
    @GetMapping("/course")
    public String course(HttpSession session, Model model) {
        User student = (User) session.getAttribute("user");
        if (student == null) {
            return "redirect:/login";
        }
        
        List<Test> tests = testService.list();
        model.addAttribute("tests", tests);
        model.addAttribute("user", student);
        return "student/course";
    }

    // 浏览技术动态
    @GetMapping("/news")
    public String news(HttpSession session, Model model) {
        User student = (User) session.getAttribute("user");
        if (student == null) {
            return "redirect:/login";
        }
        
        List<News> newsList = newsService.list();
        model.addAttribute("newsList", newsList);
        model.addAttribute("user", student);
        return "student/news";
    }

    // 浏览实验内容
    @GetMapping("/experiment")
    public String experiment(HttpSession session, Model model) {
        User student = (User) session.getAttribute("user");
        if (student == null) {
            return "redirect:/login";
        }
        
        List<Experiment> experiments = experimentService.list();
        model.addAttribute("experiments", experiments);
        model.addAttribute("user", student);
        return "student/experiment";
    }

    // 互动交流页面
    @GetMapping("/com")
    public String com(HttpSession session, Model model) {
        User student = (User) session.getAttribute("user");
        if (student == null) {
            return "redirect:/login";
        }
        
        // 获取当前学生的所有提问和回复
        List<Com> coms = comService.list(
            new com.baomidou.mybatisplus.core.conditions.query.QueryWrapper<Com>()
                .eq("username", student.getUsername())
        );
        
        model.addAttribute("coms", coms);
        model.addAttribute("user", student);
        return "student/com";
    }

    // 提交问题
    @PostMapping("/com/ask")
    @ResponseBody
    public String askQuestion(@RequestBody Com com, HttpSession session) {
        User student = (User) session.getAttribute("user");
        if (student == null) {
            return "error";
        }
        
        com.setUsername(student.getUsername());
        com.setClassname(student.getClassname());
        com.setAsktime(new Date());
        boolean result = comService.save(com);
        
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 学生注册页面
    @GetMapping("/register")
    public String registerPage(Model model) {
        // 获取所有班级信息
        List<Classes> classes = classesService.list();
        model.addAttribute("classes", classes);
        return "student/register";
    }

    // 处理学生注册
    @PostMapping("/register")
    public String register(User user, Model model) {
        // 检查用户名是否已存在
        User existingUser = userService.getOne(
            new com.baomidou.mybatisplus.core.conditions.query.QueryWrapper<User>()
                .eq("username", user.getUsername())
        );
        
        if (existingUser != null) {
            // 重新加载班级列表
            List<Classes> classes = classesService.list();
            model.addAttribute("classes", classes);
            model.addAttribute("error", "用户名已存在");
            return "student/register";
        }
        
        // 设置班级名称
        if (user.getClassId() != null) {
            Classes clazz = classesService.getById(user.getClassId());
            if (clazz != null) {
                user.setClassname(clazz.getCname());
            }
        }
        
        // 默认设置为未审核状态
        user.setCheckedok(0);
        user.setYouxiuok(0);
        
        boolean result = userService.save(user);
        
        if (result) {
            model.addAttribute("success", "注册成功，请等待教师审核");
            return "student/register_success";
        } else {
            // 重新加载班级列表
            List<Classes> classes = classesService.list();
            model.addAttribute("classes", classes);
            model.addAttribute("error", "注册失败，请重试");
            return "student/register";
        }
    }
}