package com.student.management.gui;

import com.student.management.Student;
import com.student.management.StudentManager;

import javax.swing.*;
import java.awt.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

public class AddStudentFrame extends JFrame {
    private StudentManager studentManager;
    private JTextField idField, nameField, classField;

    public AddStudentFrame(StudentManager studentManager) {
        this.studentManager = studentManager;
        setTitle("添加学生");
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

        // 姓名
        panel.add(new JLabel("姓名:"));
        nameField = new JTextField();
        panel.add(nameField);

        // 班级
        panel.add(new JLabel("班级:"));
        classField = new JTextField();
        panel.add(classField);

        // 按钮面板
        JPanel buttonPanel = new JPanel(new FlowLayout(FlowLayout.CENTER));
        JButton addBtn = new JButton("添加");
        JButton cancelBtn = new JButton("取消");

        addBtn.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                addStudent();
            }
        });

        cancelBtn.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                dispose();
            }
        });

        buttonPanel.add(addBtn);
        buttonPanel.add(cancelBtn);

        add(panel, BorderLayout.CENTER);
        add(buttonPanel, BorderLayout.SOUTH);
    }

    private void addStudent() {
        String studentId = idField.getText().trim();
        String name = nameField.getText().trim();
        String className = classField.getText().trim();

        if (studentId.isEmpty() || name.isEmpty() || className.isEmpty()) {
            JOptionPane.showMessageDialog(this, "请填写完整信息", "输入错误", JOptionPane.ERROR_MESSAGE);
            return;
        }

        try {
            Student student = new Student(studentId, name, className);
            studentManager.addStudent(student);
            JOptionPane.showMessageDialog(this, "学生添加成功");
            clearFields();
        } catch (IllegalArgumentException e) {
            JOptionPane.showMessageDialog(this, e.getMessage(), "添加失败", JOptionPane.ERROR_MESSAGE);
        }
    }

    private void clearFields() {
        idField.setText("");
        nameField.setText("");
        classField.setText("");
    }
}