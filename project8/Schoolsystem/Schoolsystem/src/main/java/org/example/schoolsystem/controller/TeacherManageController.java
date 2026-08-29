package org.example.schoolsystem.controller;

import org.example.schoolsystem.entity.*;
import org.example.schoolsystem.service.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/teacher")
public class TeacherManageController {

    @Autowired
    private TestService testService;

    @Autowired
    private NewsService newsService;

    @Autowired
    private TeacherService teacherService;

    @Autowired
    private UserService userService;

    @Autowired
    private CourseService courseService;

    @Autowired
    private ExperimentService experimentService;

    @Autowired
    private ComService comService;

    @Autowired
    private ClassesService classesService;

    // 课程基本信息管理
    @GetMapping("/course_manage")
    public String courseManage(HttpSession session, Model model) {
        Teacher teacher = (Teacher) session.getAttribute("user");
        if (teacher == null) {
            return "redirect:/login";
        }
        
        // 获取所有课程信息
        List<Test> tests = testService.list();
        model.addAttribute("tests", tests);
        model.addAttribute("teacher", teacher);
        return "teacher/course_manage";
    }

    // 添加课程信息
    @PostMapping("/course_manage/add")
    @ResponseBody
    public String addTest(@RequestBody Test test) {
        boolean result = testService.save(test);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 更新课程信息
    @PostMapping("/course_manage/update")
    @ResponseBody
    public String updateTest(@RequestBody Test test) {
        boolean result = testService.updateById(test);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 删除课程信息
    @PostMapping("/course_manage/delete/{id}")
    @ResponseBody
    public String deleteTest(@PathVariable Integer id) {
        boolean result = testService.removeById(id);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 技术动态信息管理
    @GetMapping("/news_manage")
    public String newsManage(HttpSession session, Model model) {
        Teacher teacher = (Teacher) session.getAttribute("user");
        if (teacher == null) {
            return "redirect:/login";
        }
        
        // 获取所有技术动态信息
        List<News> newsList = newsService.list();
        model.addAttribute("newsList", newsList);
        model.addAttribute("teacher", teacher);
        return "teacher/news_manage";
    }

    // 添加技术动态
    @PostMapping("/news_manage/add")
    @ResponseBody
    public String addNews(@RequestBody News news) {
        news.setNewsdate(new java.util.Date());
        boolean result = newsService.save(news);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 更新技术动态
    @PostMapping("/news_manage/update")
    @ResponseBody
    public String updateNews(@RequestBody News news) {
        news.setNewsdate(new java.util.Date());
        boolean result = newsService.updateById(news);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 删除技术动态
    @PostMapping("/news_manage/delete/{id}")
    @ResponseBody
    public String deleteNews(@PathVariable Integer id) {
        boolean result = newsService.removeById(id);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 教师信息管理
    @GetMapping("/teacher_manage")
    public String teacherManage(HttpSession session, Model model) {
        Teacher teacher = (Teacher) session.getAttribute("user");
        if (teacher == null) {
            return "redirect:/login";
        }
        
        // 获取所有教师信息
        List<Teacher> teachers = teacherService.list();
        model.addAttribute("teachers", teachers);
        model.addAttribute("teacher", teacher);
        return "teacher/teacher_manage";
    }

    // 添加教师
    @PostMapping("/teacher_manage/add")
    @ResponseBody
    public String addTeacher(@RequestBody Teacher teacher) {
        boolean result = teacherService.save(teacher);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 更新教师
    @PostMapping("/teacher_manage/update")
    @ResponseBody
    public String updateTeacher(@RequestBody Teacher teacher) {
        boolean result = teacherService.updateById(teacher);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 删除教师
    @PostMapping("/teacher_manage/delete/{id}")
    @ResponseBody
    public String deleteTeacher(@PathVariable Integer id) {
        boolean result = teacherService.removeById(id);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 学生信息管理
    @GetMapping("/student_manage")
    public String studentManage(HttpSession session, Model model) {
        Teacher teacher = (Teacher) session.getAttribute("user");
        if (teacher == null) {
            return "redirect:/login";
        }
        
        // 获取所有学生信息
        List<User> students = userService.list();
        model.addAttribute("students", students);
        model.addAttribute("teacher", teacher);
        return "teacher/student_manage";
    }

    // 添加学生
    @PostMapping("/student_manage/add")
    @ResponseBody
    public String addStudent(@RequestBody User student) {
        // 设置默认值
        student.setCheckedok(0); // 默认未审核
        student.setYouxiuok(0);  // 默认非优秀学生
        student.setUpic("/images/student.jpg"); // 默认头像
        
        boolean result = userService.save(student);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 审核学生
    @PostMapping("/student_manage/approve/{id}")
    @ResponseBody
    public String approveStudent(@PathVariable Integer id) {
        User student = userService.getById(id);
        if (student != null) {
            student.setCheckedok(1); // 设置为已审核
            boolean result = userService.updateById(student);
            if (result) {
                return "success";
            }
        }
        return "error";
    }

    // 拒绝学生
    @PostMapping("/student_manage/reject/{id}")
    @ResponseBody
    public String rejectStudent(@PathVariable Integer id) {
        User student = userService.getById(id);
        if (student != null) {
            student.setCheckedok(0); // 设置为未审核
            boolean result = userService.updateById(student);
            if (result) {
                return "success";
            }
        }
        return "error";
    }

    // 更新学生
    @PostMapping("/student_manage/update")
    @ResponseBody
    public String updateStudent(@RequestBody User student) {
        boolean result = userService.updateById(student);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 删除学生
    @PostMapping("/student_manage/delete/{id}")
    @ResponseBody
    public String deleteStudent(@PathVariable Integer id) {
        boolean result = userService.removeById(id);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 教学内容信息管理
    @GetMapping("/teaching_manage")
    public String teachingManage(HttpSession session, Model model) {
        Teacher teacher = (Teacher) session.getAttribute("user");
        if (teacher == null) {
            return "redirect:/login";
        }
        
        // 获取所有教学内容信息
        List<Course> courses = courseService.list();
        model.addAttribute("courses", courses);
        model.addAttribute("teacher", teacher);
        return "teacher/teaching_manage";
    }

    // 添加教学内容
    @PostMapping("/teaching_manage/add")
    @ResponseBody
    public String addCourse(@RequestBody Course course) {
        boolean result = courseService.save(course);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 更新教学内容
    @PostMapping("/teaching_manage/update")
    @ResponseBody
    public String updateCourse(@RequestBody Course course) {
        boolean result = courseService.updateById(course);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 删除教学内容
    @PostMapping("/teaching_manage/delete/{id}")
    @ResponseBody
    public String deleteCourse(@PathVariable Integer id) {
        boolean result = courseService.removeById(id);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 实验内容信息管理
    @GetMapping("/experiment_manage")
    public String experimentManage(HttpSession session, Model model) {
        Teacher teacher = (Teacher) session.getAttribute("user");
        if (teacher == null) {
            return "redirect:/login";
        }
        
        // 获取所有实验内容信息
        List<Experiment> experiments = experimentService.list();
        model.addAttribute("experiments", experiments);
        model.addAttribute("teacher", teacher);
        return "teacher/experiment_manage";
    }

    // 添加实验内容
    @PostMapping("/experiment_manage/add")
    @ResponseBody
    public String addExperiment(@RequestBody Experiment experiment) {
        boolean result = experimentService.save(experiment);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 更新实验内容
    @PostMapping("/experiment_manage/update")
    @ResponseBody
    public String updateExperiment(@RequestBody Experiment experiment) {
        boolean result = experimentService.updateById(experiment);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 删除实验内容
    @PostMapping("/experiment_manage/delete/{id}")
    @ResponseBody
    public String deleteExperiment(@PathVariable Integer id) {
        boolean result = experimentService.removeById(id);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }

    // 互动交流信息管理
    @GetMapping("/com_manage")
    public String comManage(HttpSession session, Model model) {
        Teacher teacher = (Teacher) session.getAttribute("user");
        if (teacher == null) {
            return "redirect:/login";
        }
        
        // 获取所有互动交流信息
        List<Com> coms = comService.list();
        model.addAttribute("coms", coms);
        model.addAttribute("teacher", teacher);
        return "teacher/com_manage";
    }

    // 回复学生问题
    @PostMapping("/com_manage/reply/{id}")
    @ResponseBody
    public String replyToStudent(@PathVariable Integer id, @RequestBody Com com) {
        Com existingCom = comService.getById(id);
        if (existingCom != null) {
            existingCom.setComrepl(com.getComrepl());
            existingCom.setRepltime(new java.util.Date());
            existingCom.setReplname("教师"); // 这里应该获取实际的教师姓名
            boolean result = comService.updateById(existingCom);
            if (result) {
                return "success";
            }
        }
        return "error";
    }

    // 删除互动交流记录
    @PostMapping("/com_manage/delete/{id}")
    @ResponseBody
    public String deleteCom(@PathVariable Integer id) {
        boolean result = comService.removeById(id);
        if (result) {
            return "success";
        } else {
            return "error";
        }
    }
}