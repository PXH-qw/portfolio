package com.student.management.gui;

import com.student.management.Course;
import com.student.management.Student;
import com.student.management.StudentManager;

import javax.swing.*;
import java.awt.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

public class InputScoreFrame extends JFrame {
    private StudentManager studentManager;
    private JTextField idField, courseField, scoreField;

    public InputScoreFrame(StudentManager studentManager) {
        this.studentManager = studentManager;
        setTitle("录入成绩");
        setSize(400, 250);
        setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
        setLocationRelativeTo(null);

        initComponents();
    }

    private void initComponents() {
        JPanel panel = new JPanel(new GridLayout(4, 2, 10, 10));
        panel.setBorder(BorderFactory.createEmptyBorder(20, 20, 20, 20));

        // 学号
        panel.add(new JLabel("学号:"));
        idField = new JTextField();
        panel.add(idField);

        // 课程名称
        panel.add(new JLabel("课程名称:"));
        courseField = new JTextField();
        panel.add(courseField);

        // 成绩
        panel.add(new JLabel("成绩:"));
        scoreField = new JTextField();
        panel.add(scoreField);

        // 按钮面板
        JPanel buttonPanel = new JPanel(new FlowLayout(FlowLayout.CENTER));
        JButton inputBtn = new JButton("录入");
        JButton cancelBtn = new JButton("取消");

        inputBtn.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                inputScore();
            }
        });

        cancelBtn.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                dispose();
            }
        });

        buttonPanel.add(inputBtn);
        buttonPanel.add(cancelBtn);

        add(panel, BorderLayout.CENTER);
        add(buttonPanel, BorderLayout.SOUTH);
    }

    private void inputScore() {
        String studentId = idField.getText().trim();
        String courseName = courseField.getText().trim();
        String scoreStr = scoreField.getText().trim();

        if (studentId.isEmpty() || courseName.isEmpty() || scoreStr.isEmpty()) {
            JOptionPane.showMessageDialog(this, "请填写完整信息", "输入错误", JOptionPane.ERROR_MESSAGE);
            return;
        }

        try {
            double score = Double.parseDouble(scoreStr);
            if (score < 0 || score > 100) {
                throw new NumberFormatException("成绩必须在0-100之间");
            }

            Course course = new Course(courseName, score);
            studentManager.addScore(studentId, course);
            JOptionPane.showMessageDialog(this, "成绩录入成功");
            clearFields();
        } catch (NumberFormatException e) {
            JOptionPane.showMessageDialog(this, "请输入有效的成绩", "输入错误", JOptionPane.ERROR_MESSAGE);
        } catch (IllegalArgumentException e) {
            JOptionPane.showMessageDialog(this, e.getMessage(), "录入失败", JOptionPane.ERROR_MESSAGE);
        }
    }

    private void clearFields() {
        idField.setText("");
        courseField.setText("");
        scoreField.setText("");
    }
}