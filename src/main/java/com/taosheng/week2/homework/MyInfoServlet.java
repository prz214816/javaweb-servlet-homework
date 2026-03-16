package com.taosheng.week2.homework;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet; // 必须导入这个包
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Date;

// 必须加这个注解，指定路径 /info
@WebServlet("/info")
public class MyInfoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 解决中文乱码
        response.setContentType("text/html;charset=utf-8");
        PrintWriter out = response.getWriter();
        // 你的姓名和学号
        out.write("<h1>Name : 彭仁智</h1>");
        out.write("<h1>ID : 2024061810000109</h1>");
        out.write("<h1>Date and Time : " + new Date() + "</h1>");
        out.close();
    }
}