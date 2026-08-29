package com.student.management;

import javax.swing.SwingUtilities;
// 导入 MainFrame 所在包，确保能正确找到该类
import com.student.management.gui.MainFrame; 

public class StudentManagementSystem {
    public static void main(String[] args) {
        // 使用 SwingUtilities 确保 UI 在 EDT 线程中创建
        SwingUtilities.invokeLater(new Runnable() {
            @Override
            public void run() {
                // 创建学生管理系统
                StudentManager studentManager = new StudentManager();
                // 显示主界面
                MainFrame mainFrame = new MainFrame(studentManager);
                mainFrame.setVisible(true);
            }
        });
    }
}