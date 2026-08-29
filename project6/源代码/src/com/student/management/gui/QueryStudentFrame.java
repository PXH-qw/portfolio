package com.student.management.gui;

import com.student.management.Course;
import com.student.management.Student;
import com.student.management.StudentManager;

import javax.swing.*;
import java.awt.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.util.List;

public class QueryStudentFrame extends JFrame {
    private StudentManager studentManager;
    private JTextField queryField;
    private JRadioButton idRadio, nameRadio;
    private JTextArea resultArea;

    public QueryStudentFrame(StudentManager studentManager) {
        this.studentManager = studentManager;
        setTitle("查询学生");
        setSize(500, 400);
        setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
        setLocationRelativeTo(null);

        initComponents();
    }

    private void initComponents() {
        JPanel panel = new JPanel(new BorderLayout(10, 10));
        panel.setBorder(BorderFactory.createEmptyBorder(20, 20, 20, 20));

        // 查询方式选择
        JPanel queryPanel = new JPanel(new FlowLayout(FlowLayout.LEFT));
        idRadio = new JRadioButton("按学号查询", true);
        nameRadio = new JRadioButton("按姓名查询");
        ButtonGroup group = new ButtonGroup();
        group.add(idRadio);
        group.add(nameRadio);

        queryPanel.add(idRadio);
        queryPanel.add(nameRadio);
        queryPanel.add(new JLabel("查询内容:"));
        queryField = new JTextField(15);
        queryPanel.add(queryField);

        // 结果显示区域
        resultArea = new JTextArea();
        resultArea.setEditable(false);
        resultArea.setLineWrap(true);
        JScrollPane scrollPane = new JScrollPane(resultArea);

        // 按钮
        JButton queryBtn = new JButton("查询");
        JButton clearBtn = new JButton("清空");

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
        buttonPanel.add(queryBtn);
        buttonPanel.add(clearBtn);

        // 添加组件到面板
        panel.add(queryPanel, BorderLayout.NORTH);
        panel.add(scrollPane, BorderLayout.CENTER);
        panel.add(buttonPanel, BorderLayout.SOUTH);

        add(panel);
    }

    private void queryStudent() {
        String queryText = queryField.getText().trim();
        if (queryText.isEmpty()) {
            JOptionPane.showMessageDialog(this, "请输入查询内容", "输入错误", JOptionPane.ERROR_MESSAGE);
            return;
        }

        resultArea.setText("");

        try {
            if (idRadio.isSelected()) {
                Student student = studentManager.findStudentById(queryText);
                if (student != null) {
                    displayStudent(student);
                } else {
                    resultArea.setText("未找到学号为 " + queryText + " 的学生");
                }
            } else {
                List<Student> students = studentManager.findStudentsByName(queryText);
                if (students.isEmpty()) {
                    resultArea.setText("未找到姓名包含 " + queryText + " 的学生");
                } else {
                    for (Student student : students) {
                        displayStudent(student);
                        resultArea.append("------------------------\n");
                    }
                }
            }
        } catch (Exception e) {
            resultArea.setText("查询出错: " + e.getMessage());
        }
    }

    private void displayStudent(Student student) {
        resultArea.append(student.toString() + "\n");
        resultArea.append("总分: " + student.getTotalScore() + "\n");
        resultArea.append("平均分: " + String.format("%.2f", student.getAverageScore()) + "\n\n");
        resultArea.append("课程成绩:\n");
        
        for (Course course : student.getCourses()) {
            resultArea.append("- " + course.toString() + "\n");
        }
        
        resultArea.append("\n");
    }

    private void clearFields() {
        queryField.setText("");
        resultArea.setText("");
    }
}