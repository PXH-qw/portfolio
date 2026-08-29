package com.student.management;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

public class Student implements Serializable {
    private static final long serialVersionUID = 1L;
    private String studentId;      // 学号
    private String name;           // 姓名
    private String className;      // 班级
    private List<Course> courses;  // 课程成绩列表

    public Student(String studentId, String name, String className) {
        this.studentId = studentId;
        this.name = name;
        this.className = className;
        this.courses = new ArrayList<>();
    }

    // 添加课程成绩
    public void addCourse(Course course) {
        courses.add(course);
    }

    // 获取学生总分
    public double getTotalScore() {
        double total = 0;
        for (Course course : courses) {
            total += course.getScore();
        }
        return total;
    }

    // 获取学生平均分
    public double getAverageScore() {
        if (courses.isEmpty()) {
            return 0;
        }
        return getTotalScore() / courses.size();
    }

    // Getter和Setter方法
    public String getStudentId() {
        return studentId;
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getClassName() {
        return className;
    }

    public void setClassName(String className) {
        this.className = className;
    }

    public List<Course> getCourses() {
        return courses;
    }

    public void setCourses(List<Course> courses) {
        this.courses = courses;
    }

    @Override
    public String toString() {
        return "学号: " + studentId + ", 姓名: " + name + ", 班级: " + className;
    }
}