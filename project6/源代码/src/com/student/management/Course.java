package com.student.management;

import java.io.Serializable;

public class Course implements Serializable {
    private static final long serialVersionUID = 1L;
    private String courseName;  // 课程名称
    private double score;       // 成绩分数

    public Course(String courseName, double score) {
        this.courseName = courseName;
        this.score = score;
    }

    // Getter和Setter方法
    public String getCourseName() {
        return courseName;
    }

    public void setCourseName(String courseName) {
        this.courseName = courseName;
    }

    public double getScore() {
        return score;
    }

    public void setScore(double score) {
        this.score = score;
    }

    @Override
    public String toString() {
        return courseName + ": " + score;
    }
}