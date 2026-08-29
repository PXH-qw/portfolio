package com.student.management.gui;

import com.student.management.StudentManager;

import javax.swing.*;
import java.awt.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

public class MainFrame extends JFrame {
    private StudentManager studentManager;

    public MainFrame(StudentManager studentManager) {
        this.studentManager = studentManager;
        setTitle("学生成绩管理系统");
        setSize(600, 400);
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        setLocationRelativeTo(null);

        initComponents();
    }

    private void initComponents() {
        JPanel panel = new JPanel(new GridLayout(7, 1, 10, 10));
        panel.setBorder(BorderFactory.createEmptyBorder(20, 20, 20, 20));

        // 添加学生按钮
        JButton addStudentBtn = new JButton("添加学生");
        addStudentBtn.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                new AddStudentFrame(studentManager).setVisible(true);
            }
        });

        // 录入成绩按钮
        JButton inputScoreBtn = new JButton("录入成绩");
        inputScoreBtn.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                new InputScoreFrame(studentManager).setVisible(true);
            }
        });

        // 查看所有学生按钮
        JButton viewAllBtn = new JButton("查看所有学生及成绩");
        viewAllBtn.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                new ViewAllStudentsFrame(studentManager).setVisible(true);
            }
        });

        // 查询学生按钮
        JButton queryBtn = new JButton("查询学生");
        queryBtn.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                new QueryStudentFrame(studentManager).setVisible(true);
            }
        });

        // 统计分析按钮
        JButton statisticsBtn = new JButton("统计分析");
        statisticsBtn.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                new StatisticsFrame(studentManager).setVisible(true);
            }
        });

        // 删除学生按钮
        JButton deleteBtn = new JButton("删除学生");
        deleteBtn.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                new DeleteStudentFrame(studentManager).setVisible(true);
            }
        });

        // 退出按钮
        JButton exitBtn = new JButton("退出系统");
        exitBtn.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                int choice = JOptionPane.showConfirmDialog(
                        MainFrame.this, 
                        "确定要退出系统吗？", 
                        "确认退出", 
                        JOptionPane.YES_NO_OPTION
                );
                if (choice == JOptionPane.YES_OPTION) {
                    // 保存数据
                    studentManager.saveData();
                    System.exit(0);
                }
            }
        });

        // 添加按钮到面板
        panel.add(addStudentBtn);
        panel.add(inputScoreBtn);
        panel.add(viewAllBtn);
        panel.add(queryBtn);
        panel.add(statisticsBtn);
        panel.add(deleteBtn);
        panel.add(exitBtn);

        add(panel);
    }
}
