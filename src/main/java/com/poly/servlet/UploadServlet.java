package com.poly.servlet;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import javax.servlet.annotation.MultipartConfig;
import java.io.File;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;



public class UploadServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            // Lấy file từ request
            Part part = req.getPart("photo");

            // Lấy thư mục /files trên server
            String path = req.getServletContext().getRealPath("/files");
            File dir = new File(path);
            if (!dir.exists()) dir.mkdirs();

            // Lưu file
            String fileName = part.getSubmittedFileName();
            part.write(path + File.separator + fileName);

            // Chuẩn bị dữ liệu trả về JSON
            Map<String, Object> info = new HashMap<>();
            info.put("name", fileName);
            info.put("type", part.getContentType());
            info.put("size", part.getSize());

            // Gửi JSON về client
            ObjectMapper mapper = new ObjectMapper();
            resp.setContentType("application/json");
            resp.setCharacterEncoding("utf-8");
            resp.getWriter().print(mapper.writeValueAsString(info));

        } catch (Exception e) {
            e.printStackTrace();
            resp.setStatus(500);
            resp.getWriter().print("{\"error\": \"" + e.getMessage() + "\"}");
        }
    }
}