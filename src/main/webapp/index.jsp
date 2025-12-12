<%@ page pageEncoding="utf-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8">
    <title>Trang chủ - Lab 7 Java 4</title>
    <style>
        /* Hiệu ứng nền Gradient sáng sủa */
        body {
            background: #f0f2f5; /* Nền xám rất nhạt */
        }

        /* Banner chính (Hero Section) */
        .hero-banner {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); /* Tím xanh hiện đại */
            color: white;
            border-radius: 20px;
            padding: 3rem;
            box-shadow: 0 10px 25px rgba(118, 75, 162, 0.3);
            position: relative;
            overflow: hidden;
        }

        /* Hiệu ứng bóng mờ trang trí trong banner */
        .hero-banner::before {
            content: "";
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 60%);
            transform: rotate(30deg);
        }

        /* Thẻ bài tập (Card) */
        .feature-card {
            border: none;
            border-radius: 20px;
            background: white;
            transition: all 0.4s ease; /* Hiệu ứng mượt mà */
            height: 100%;
            position: relative;
            z-index: 1;
            overflow: hidden;
        }

        /* Hiệu ứng khi di chuột vào thẻ */
        .feature-card:hover {
            transform: translateY(-10px); /* Nổi lên trên */
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }

        /* Icon lớn */
        .big-icon {
            font-size: 3.5rem;
            margin-bottom: 1rem;
            background: -webkit-linear-gradient(#eee, #333);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        /* Màu riêng cho icon từng bài */
        .icon-ajax { background: -webkit-linear-gradient(45deg, #FF512F, #DD2476); -webkit-background-clip: text; }
        .icon-rest { background: -webkit-linear-gradient(45deg, #11998e, #38ef7d); -webkit-background-clip: text; }

        .btn-custom {
            border-radius: 50px;
            padding: 10px 30px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: 0.3s;
        }
    </style>
</head>
<body>
    <jsp:include page="_menu.jsp"/>

    <div class="container mt-4">

        <div class="hero-banner text-center mb-5 animate__animated animate__fadeInDown">
            <h1 class="display-4 fw-bold"><i class="fa-brands fa-java"></i> LẬP TRÌNH JAVA 4</h1>
            <p class="lead mb-0">Lab 7: Thực hành kỹ thuật <strong>Ajax Fetch API</strong> & Xây dựng <strong>RESTful Web Service</strong></p>
            <hr class="my-4" style="border-color: rgba(255,255,255,0.3);">
            <p class="small opacity-75">Công nghệ: Servlet 6.0 (Jakarta EE), Jackson JSON, Bootstrap 5</p>
        </div>

        <div class="row g-4">

            <div class="col-md-6">
                <div class="card feature-card p-4 text-center shadow-sm">
                    <div class="card-body">
                        <div class="big-icon icon-ajax">
                            <i class="fa-solid fa-bolt"></i>
                        </div>
                        <h3 class="card-title fw-bold text-dark">Phần 1: Basic Ajax</h3>
                        <p class="card-text text-muted">
                            Kỹ thuật giao tiếp bất đồng bộ. Lấy dữ liệu JSON và Upload file lên Server mà
                            <span class="text-danger fw-bold">không cần tải lại trang</span>.
                        </p>
                        <ul class="list-unstyled text-secondary small mb-4">
                            <li><i class="fa-solid fa-check text-success"></i> Fetch API (GET/POST)</li>
                            <li><i class="fa-solid fa-check text-success"></i> Upload Multipart Form</li>
                        </ul>
                        <a href="ajax.jsp" class="btn btn-outline-danger btn-custom stretched-link">
                            Thực hành ngay <i class="fa-solid fa-arrow-right ms-2"></i>
                        </a>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card feature-card p-4 text-center shadow-sm">
                    <div class="card-body">
                        <div class="big-icon icon-rest">
                            <i class="fa-solid fa-server"></i>
                        </div>
                        <h3 class="card-title fw-bold text-dark">Phần 2: REST Client</h3>
                        <p class="card-text text-muted">
                            Xây dựng ứng dụng quản lý nhân viên (SPA) tương tác với RESTful API chuẩn.
                        </p>
                        <ul class="list-unstyled text-secondary small mb-4">
                            <li><i class="fa-solid fa-check text-success"></i> REST Methods (GET, POST, PUT, DELETE)</li>
                            <li><i class="fa-solid fa-check text-success"></i> Full CRUD Chức năng</li>
                        </ul>
                        <a href="manager.jsp" class="btn btn-outline-success btn-custom stretched-link">
                            Quản lý ngay <i class="fa-solid fa-arrow-right ms-2"></i>
                        </a>
                    </div>
                </div>
            </div>

        </div>

        <div class="text-center mt-5 mb-3 text-muted small">
            &copy; 2025 Lab 7 - FPT Polytechnic. Designed with <i class="fa-solid fa-heart text-danger"></i> & Bootstrap 5.
        </div>
    </div>
</body>
</html>