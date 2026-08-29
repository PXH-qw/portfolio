package com.student.management;

import java.io.*;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class StudentManager {
    private List<Student> students;
    private static final String FILE_PATH = "students.dat";

    public StudentManager() {
        students = new ArrayList<>();
        loadData(); // 加载数据
    }

    // 添加学生
    public void addStudent(Student student) {
        // 检查学号是否已存在
        for (Student s : students) {
            if (s.getStudentId().equals(student.getStudentId())) {
                throw new IllegalArgumentException("学号已存在");
            }
        }
        students.add(student);
    }

    // 录入成绩
    public void addScore(String studentId, Course course) {
        Student student = findStudentById(studentId);
        if (student == null) {
            throw new IllegalArgumentException("未找到该学号的学生");
        }
        // 检查课程是否已存在
        for (Course c : student.getCourses()) {
            if (c.getCourseName().equals(course.getCourseName())) {
                c.setScore(course.getScore());
                return;
            }
        }
        student.addCourse(course);
    }

    // 查看所有学生
    public List<Student> getAllStudents() {
        return new ArrayList<>(students);
    }

    // 按学号查找学生
    public Student findStudentById(String studentId) {
        for (Student student : students) {
            if (student.getStudentId().equals(studentId)) {
                return student;
            }
        }
        return null;
    }

    // 按姓名查找学生
    public List<Student> findStudentsByName(String name) {
        return students.stream()
                .filter(student -> student.getName().contains(name))
                .collect(Collectors.toList());
    }

    // 删除学生
    public void deleteStudent(String studentId) {
        Student student = findStudentById(studentId);
        if (student != null) {
            students.remove(student);
        } else {
            throw new IllegalArgumentException("未找到该学号的学生");
        }
    }

    // 统计学生平均分和总分
    public List<Student> getStudentStatistics() {
        return new ArrayList<>(students); // 返回所有学生，包含计算好的平均分和总分
    }

    // 统计课程最高分、最低分和平均分
    public CourseStatistics getCourseStatistics(String courseName) {
        double maxScore = 0;
        double minScore = 100;
        double totalScore = 0;
        int count = 0;

        for (Student student : students) {
            for (Course course : student.getCourses()) {
                if (course.getCourseName().equals(courseName)) {
                    maxScore = Math.max(maxScore, course.getScore());
                    minScore = Math.min(minScore, course.getScore());
                    totalScore += course.getScore();
                    count++;
                }
            }
        }

        if (count == 0) {
            throw new IllegalArgumentException("未找到该课程");
        }

        double averageScore = totalScore / count;
        return new CourseStatistics(courseName, maxScore, minScore, averageScore);
    }

    // 保存数据到文件
    public void saveData() {
        try (ObjectOutputStream oos = new ObjectOutputStream(new FileOutputStream(FILE_PATH))) {
            oos.writeObject(students);
        } catch (IOException e) {
            throw new RuntimeException("保存数据失败", e);
        }
    }

    // 从文件加载数据
    @SuppressWarnings("unchecked")
    public void loadData() {
        File file = new File(FILE_PATH);
        if (file.exists()) {
            try (ObjectInputStream ois = new ObjectInputStream(new FileInputStream(FILE_PATH))) {
                students = (List<Student>) ois.readObject();
            } catch (IOException | ClassNotFoundException e) {
                System.err.println("加载数据失败: " + e.getMessage());
                students = new ArrayList<>();
            }
        }
    }

    // 课程统计结果内部类
    public static class CourseStatistics {
        private String courseName;
        private double maxScore;
        private double minScore;
        private double averageScore;

        public CourseStatistics(String courseName, double maxScore, double minScore, double averageScore) {
            this.courseName = courseName;
            this.maxScore = maxScore;
            this.minScore = minScore;
            this.averageScore = averageScore;
        }

        // Getter方法
        public String getCourseName() {
            return courseName;
        }

        public double getMaxScore() {
            return maxScore;
        }

        public double getMinScore() {
            return minScore;
        }

        public double getAverageScore() {
            return averageScore;
        }

        @Override
        public String toString() {
            return "课程: " + courseName +
                   ", 最高分: " + maxScore +
                   ", 最低分: " + minScore +
                   ", 平均分: " + String.format("%.2f", averageScore);
        }
    }
}