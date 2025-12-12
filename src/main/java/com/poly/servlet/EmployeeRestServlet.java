package com.poly.servlet;

import com.poly.model.Employee;
import com.poly.util.RestIO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/employees/*")
public class EmployeeRestServlet extends HttpServlet {
    // Giả lập Database
    private Map<String, Employee> map = new HashMap<>();

    @Override
    public void init() throws ServletException {
        // Khởi tạo dữ liệu mẫu
        map.put("NV01", new Employee("NV01", "Nguyễn Văn Tèo", true, 500.0));
        map.put("NV02", new Employee("NV02", "Trần Thị Nở", false, 1500.0));
        map.put("NV03", new Employee("NV03", "Lê Chí Phèo", true, 5000.0));
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String info = req.getPathInfo(); // Lấy phần sau /employees
        if (info == null || info.length() <= 1) {
            // GET: /employees -> Lấy danh sách
            RestIO.writeObject(resp, map.values());
        } else {
            // GET: /employees/NV01 -> Lấy 1 nhân viên
            String id = info.substring(1).trim(); // Bỏ dấu /
            RestIO.writeObject(resp, map.get(id));
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // POST: /employees -> Thêm mới
        Employee emp = RestIO.readObject(req, Employee.class);
        map.put(emp.getId(), emp);
        RestIO.writeObject(resp, emp);
    }

    @Override
    protected void doPut(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // PUT: /employees/NV01 -> Cập nhật
        String id = req.getPathInfo().substring(1).trim();
        Employee emp = RestIO.readObject(req, Employee.class);
        // Đảm bảo ID đúng
        if(!id.equals(emp.getId())) emp.setId(id);

        map.put(id, emp);
        RestIO.writeEmptyObject(resp);
    }

    @Override
    protected void doDelete(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // DELETE: /employees/NV01 -> Xóa
        String pathInfo = req.getPathInfo();
        if (pathInfo != null && pathInfo.length() > 1) {
            String id = pathInfo.substring(1).trim();
            map.remove(id);
        }
        RestIO.writeEmptyObject(resp);
    }
}