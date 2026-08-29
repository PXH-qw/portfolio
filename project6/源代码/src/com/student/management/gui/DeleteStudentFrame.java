package com.student.management.gui;

import com.student.management.Course;  // 新增Course类导入
import com.student.management.Student;
import com.student.management.StudentManager;

import javax.swing.*;
import java.awt.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

public class DeleteStudentFrame extends JFrame {
    private StudentManager studentManager;
    private JTextField idField;
    private JTextArea infoArea;

    public DeleteStudentFrame(StudentManager studentManager) {
        this.studentManager = studentManager;
        setTitle("删除学生");
        setSize(400, 300);
        setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
        setLocationRelativeTo(null);

        initComponents();
    }

    private void initComponents() {
        JPanel panel = new JPanel(new BorderLayout(10, 10));
        panel.setBorder(BorderFactory.createEmptyBorder(20, 20, 20, 20));

        // 学号输入
        JPanel idPanel = new JPanel(new FlowLayout(FlowLayout.LEFT));
        idPanel.add(new JLabel("学号:"));
        idField = new JTextField(15);
        idPanel.add(idField);

        // 学生信息显示
        infoArea = new JTextArea();
        infoArea.setEditable(false);
        infoArea.setLineWrap(true);
        JScrollPane scrollPane = new JScrollPane(infoArea);

        // 按钮
        JButton deleteBtn = new JButton("删除");
        JButton queryBtn = new JButton("查询");
        JButton clearBtn = new JButton("清空");

        deleteBtn.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                deleteStudent();
            }
        });

        queryBtn.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                queryStudent();
            }
        });

        clearBtn.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                clearFields();
            }
        });

        JPanel buttonPanel = new JPanel(new FlowLayout(FlowLayout.RIGHT));
        buttonPanel.add(clearBtn);
        buttonPanel.add(queryBtn);
        buttonPanel.add(deleteBtn);

        // 添加组件到面板
        panel.add(idPanel, BorderLayout.NORTH);
        panel.add(scrollPane, BorderLayout.CENTER);
        panel.add(buttonPanel, BorderLayout.SOUTH);

        add(panel);
    }

    private void queryStudent() {
        String studentId = idField.getText().trim();
        if (studentId.isEmpty()) {
            JOptionPane.showMessageDialog(this, "请输入学号", "输入错误", JOptionPane.ERROR_MESSAGE);
            return;
        }

        Student student = studentManager.findStudentById(studentId);
        if (student != null) {
            infoArea.setText(student.toString() + "\n\n");
            infoArea.append("课程成绩:\n");
            for (Course course : student.getCourses()) {  // 使用Course类
                infoArea.append("- " + course.toString() + "\n");
            }
            infoArea.append("\n总分: " + student.getTotalScore() + "\n");
            infoArea.append("平均分: " + String.format("%.2f", student.getAverageScore()));
        } else {
            infoArea.setText("未找到学号为 " + studentId + " 的学生");
        }
    }

    private void deleteStudent() {
        String studentId = idField.getText().trim();
        if (studentId.isEmpty()) {
            JOptionPane.showMessageDialog(this, "请输入学号", "输入错误", JOptionPane.ERROR_MESSAGE);
            return;
        }

        Student student = studentManager.findStudentById(studentId);
        if (student == null) {
            JOptionPane.showMessageDialog(this, "未找到该学号的学生", "删除失败", JOptionPane.ERROR_MESSAGE);
            return;
        }

        int choice = JOptionPane.showConfirmDialog(
                this,
                "确定要删除 " + student.getName() + " 的所有信息吗？",
                "确认删除",
                JOptionPane.YES_NO_OPTION
        );

        if (choice == JOptionPane.YES_OPTION) {
            try {
                studentManager.deleteStudent(studentId);
                JOptionPane.showMessageDialog(this, "学生删除成功");
                clearFields();
            } catch (IllegalArgumentException e) {
                JOptionPane.showMessageDialog(this, e.getMessage(), "删除失败", JOptionPane.ERROR_MESSAGE);
            }
        }
    }

    private void clearFields() {
        idField.setText("");
        infoArea.setText("");
    }
}