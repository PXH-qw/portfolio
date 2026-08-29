package org.example.schoolsystem.controller;

import org.example.schoolsystem.entity.Teacher;
import org.example.schoolsystem.entity.User;
import org.example.schoolsystem.service.TeacherService;
import org.example.schoolsystem.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
public class MainController {

    @Autowired
    private UserService userService;

    @Autowired
    private TeacherService teacherService;

    @GetMapping("/")
    public String index() {
        return "index";
    }

    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    @PostMapping("/login")
    public String login(@RequestParam String username,
                        @RequestParam String password,
                        @RequestParam String userType,
                        HttpSession session,
                        Model model) {
        
        System.out.println("Login attempt - Username: " + username + ", Password: " + password + ", UserType: " + userType);
        
        if ("student".equals(userType)) {
            // 学生登录验证
            User user = userService.getOne(
                new com.baomidou.mybatisplus.core.conditions.query.QueryWrapper<User>()
                    .eq("username", username)
                    .eq("userpassword", password)
            );
            
            System.out.println("Student query result: " + user);
            
            if (user != null && user.getCheckedok() == 1) { // 检查是否已审核通过
                session.setAttribute("user", user);
                session.setAttribute("userType", "student");
                return "redirect:/student/dashboard";
            } else if (user != null && user.getCheckedok() == 0) {
                model.addAttribute("error", "账户尚未审核通过，请联系管理员");
                return "login";
            }
        } else if ("teacher".equals(userType)) {
            // 教师登录验证
            Teacher teacher = teacherService.getOne(
                new com.baomidou.mybatisplus.core.conditions.query.QueryWrapper<Teacher>()
                    .eq("tname", username)
                    .eq("tpassword", password)
            );
            
            System.out.println("Teacher query result: " + teacher);
            
            if (teacher != null) {
                session.setAttribute("user", teacher);
                session.setAttribute("userType", "teacher");
                return "redirect:/teacher/dashboard";
            }
        }
        
        model.addAttribute("error", "用户名或密码错误");
        return "login";
    }

    @GetMapping("/teacher/dashboard")
    public String teacherDashboard(HttpSession session, Model model) {
        Teacher teacher = (Teacher) session.getAttribute("user");
        if (teacher == null) {
            return "redirect:/login";
        }
        model.addAttribute("teacher", teacher);
        return "teacher/dashboard";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }
}