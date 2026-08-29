package com.student.management.gui;

import com.student.management.Course;
import com.student.management.Student;
import com.student.management.StudentManager;

import javax.swing.*;
import javax.swing.table.DefaultTableModel;
import java.awt.*;
import java.util.List;

public class ViewAllStudentsFrame extends JFrame {
    private StudentManager studentManager;
    private JTable table;
    private DefaultTableModel tableModel;

    public ViewAllStudentsFrame(StudentManager studentManager) {
        this.studentManager = studentManager;
        setTitle("所有学生及成绩");
        setSize(800, 600);
        setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
        setLocationRelativeTo(null);

        initComponents();
        updateTable();
    }

    private void initComponents() {
        // 表格列名
        String[] columnNames = {"学号", "姓名", "班级", "课程", "成绩", "总分", "平均分"};
        tableModel = new DefaultTableModel(columnNames, 0);
        table = new JTable(tableModel);
        table.setAutoResizeMode(JTable.AUTO_RESIZE_ALL_COLUMNS);

        JScrollPane scrollPane = new JScrollPane(table);
        add(scrollPane, BorderLayout.CENTER);
    }

    private void updateTable() {
        tableModel.setRowCount(0); // 清空表格
        List<Student> students = studentManager.getAllStudents();

        for (Student student : students) {
            for (int i = 0; i < student.getCourses().size(); i++) {
                Object[] row = new Object[7];
                row[0] = student.getStudentId();
                row[1] = student.getName();
                row[2] = student.getClassName();
                row[3] = student.getCourses().get(i).getCourseName();
                row[4] = student.getCourses().get(i).getScore();
                
                // 只在第一行显示总分和平均分
                if (i == 0) {
                    row[5] = student.getTotalScore();
                    row[6] = String.format("%.2f", student.getAverageScore());
                } else {
                    row[5] = "";
                    row[6] = "";
                }
                
                tableModel.addRow(row);
            }
        }
    }
}