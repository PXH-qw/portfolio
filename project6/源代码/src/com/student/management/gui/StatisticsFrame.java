package com.student.management.gui;
import com.student.management.Course;
import com.student.management.Student;
import com.student.management.StudentManager;
import javax.swing.*;
import java.awt.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.util.List;
import java.util.HashSet;
import java.util.Set;

public class StatisticsFrame extends JFrame {
    private StudentManager studentManager;
    private JTextArea resultArea;
    private JComboBox<String> courseComboBox;
    
    public StatisticsFrame(StudentManager studentManager) {
        this.studentManager = studentManager;
        setTitle("统计分析");
        setSize(600, 500);
        setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
        setLocationRelativeTo(null);
        initComponents();
        updateCourseList();
    }
    
    private void initComponents() {
        JPanel panel = new JPanel(new BorderLayout(10, 10));
        panel.setBorder(BorderFactory.createEmptyBorder(20, 20, 20, 20));
        
        // 课程选择
        JPanel coursePanel = new JPanel(new FlowLayout(FlowLayout.LEFT));
        coursePanel.add(new JLabel("选择课程:"));
        courseComboBox = new JComboBox<>();
        courseComboBox.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                showCourseStatistics();
            }
        });
        coursePanel.add(courseComboBox);
        
        // 结果显示区域
        resultArea = new JTextArea();
        resultArea.setEditable(false);
        resultArea.setLineWrap(true);
        JScrollPane scrollPane = new JScrollPane(resultArea);
        
        // 学生统计按钮
        JButton studentStatsBtn = new JButton("显示学生统计");
        studentStatsBtn.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                showStudentStatistics();
            }
        });
        JPanel buttonPanel = new JPanel(new FlowLayout(FlowLayout.RIGHT));
        buttonPanel.add(studentStatsBtn);
        
        // 添加组件到面板
        panel.add(coursePanel, BorderLayout.NORTH);
        panel.add(scrollPane, BorderLayout.CENTER);
        panel.add(buttonPanel, BorderLayout.SOUTH);
        add(panel);
    }
    
    private void updateCourseList() {
        courseComboBox.removeAllItems();
        List<Student> students = studentManager.getAllStudents();
        
        if (students.isEmpty()) {
            courseComboBox.addItem("没有课程数据");
            return;
        }
        
        // 使用Set来存储课程名称，确保不重复
        Set<String> courseNames = new HashSet<>();
        for (Student student : students) {
            for (Course course : student.getCourses()) {
                courseNames.add(course.getCourseName());
            }
        }
        
        if (courseNames.isEmpty()) {
            courseComboBox.addItem("没有课程数据");
        } else {
            for (String courseName : courseNames) {
                courseComboBox.addItem(courseName);
            }
            // 选中第一个课程并显示统计信息
            if (courseComboBox.getItemCount() > 0) {
                courseComboBox.setSelectedIndex(0);
                showCourseStatistics();
            }
        }
    }
    
    private void showCourseStatistics() {
        String courseName = (String) courseComboBox.getSelectedItem();
        if (courseName.equals("没有课程数据")) {
            resultArea.setText("当前没有课程数据可供统计");
            return;
        }
        
        try {
            StudentManager.CourseStatistics stats = studentManager.getCourseStatistics(courseName);
            resultArea.setText(stats.toString() + "\n\n");
        } catch (IllegalArgumentException e) {
            resultArea.setText(e.getMessage());
        }
    }
    
    private void showStudentStatistics() {
        List<Student> students = studentManager.getStudentStatistics();
        if (students.isEmpty()) {
            resultArea.setText("当前没有学生数据可供统计");
            return;
        }
        
        resultArea.setText("学生成绩统计:\n\n");
        for (Student student : students) {
            resultArea.append(student.toString() + "\n");
            resultArea.append("总分: " + student.getTotalScore() + "\n");
            resultArea.append("平均分: " + String.format("%.2f", student.getAverageScore()) + "\n\n");
        }
    }
}