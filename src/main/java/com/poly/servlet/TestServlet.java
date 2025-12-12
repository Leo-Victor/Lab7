package com.poly.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

// Mapping tất cả các đường dẫn đề bài yêu cầu vào đây
@WebServlet({
        "/account/sign-up", "/account/change-password", "/account/edit-profile",
        "/video/list", "/video/detail", "/video/like", "/video/share",
        "/admin/video", "/admin/user", "/admin/like", "/admin/share"
})
public class TestServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String uri = req.getRequestURI();
        String title = "";

        // Logic phân loại tiêu đề trang để hiển thị cho đúng màu
        if(uri.contains("/admin/")) {
            title = "TRANG QUẢN TRỊ (ADMIN ONLY)";
        }
        // Các trang cần đăng nhập
        else if (uri.contains("/account/edit-profile") ||
                uri.contains("/account/change-password") ||
                uri.contains("/video/like") ||
                uri.contains("/video/share")) {
            title = "TRANG NGƯỜI DÙNG (USER)";
        }
        // Các trang công khai (Public)
        else {
            title = "TRANG CÔNG KHAI (PUBLIC)";
        }

        req.setAttribute("pageTitle", title);
        req.setAttribute("requestURI", uri);
        req.getRequestDispatcher("/views/page.jsp").forward(req, resp);
    }
}
