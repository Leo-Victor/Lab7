package com.poly.servlet;

import com.poly.model.Employee;
import com.poly.util.RestIO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/bai1/json")
public class Bai1Servlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Tạo đối tượng nhân viên giả lập
        Employee emp = new Employee("TeoNV", "Nguyễn Văn Tèo", true, 950.5);
        // Sử dụng RestIO để trả về JSON
        RestIO.writeObject(resp, emp);
    }
}