<%@ page pageEncoding="utf-8"%>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<style>
    /* Gradient nền nhẹ nhàng cho toàn trang web */
    body {
        background: linear-gradient(120deg, #fdfbfb 0%, #ebedee 100%);
        min-height: 100vh;
        font-family: 'Segoe UI', sans-serif;
    }
    .navbar-brand { font-weight: bold; color: #0d6efd !important; }
    .nav-link { font-weight: 500; }
    .nav-link:hover { color: #0d6efd !important; }
    .card { border: none; border-radius: 12px; } /* Bo tròn card */
</style>

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm mb-4 sticky-top">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <i class="fa-solid fa-laptop-code"></i> Lab 7 Java 4
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link" href="index.jsp">Trang chủ</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="ajax.jsp">Demo Ajax</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="manager.jsp">Quản lý NV</a>
                </li>
            </ul>
        </div>
    </div>
</nav>