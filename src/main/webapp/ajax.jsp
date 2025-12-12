<%@ page pageEncoding="utf-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8">
    <title>Ajax Demo - Lab 7</title>
</head>
<body>
    <jsp:include page="_menu.jsp"/>

    <div class="container">
        <div class="row">
            <div class="col-md-6 mb-4">
                <div class="card shadow h-100">
                    <div class="card-header text-white p-3" style="background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%); border-top-left-radius: 12px; border-top-right-radius: 12px;">
                        <h5 class="mb-0"><i class="fa-solid fa-download"></i> Bài 1: Fetch JSON Data</h5>
                    </div>
                    <div class="card-body">
                        <p class="text-muted">Nhấn nút bên dưới để gọi Servlet và nhận dữ liệu JSON.</p>
                        <button onclick="loadBai1()" class="btn btn-outline-primary w-100 mb-3 rounded-pill">
                            <i class="fa-solid fa-cloud-arrow-down"></i> Tải dữ liệu
                        </button>

                        <label class="fw-bold small text-uppercase text-muted">Kết quả:</label>
                        <div class="bg-light border rounded p-3 mt-2 position-relative">
                            <pre id="result1" class="text-primary m-0 fw-bold" style="min-height: 100px;">Waiting for action...</pre>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-6 mb-4">
                <div class="card shadow h-100">
                    <div class="card-header text-white p-3" style="background: linear-gradient(to right, #43e97b 0%, #38f9d7 100%); border-top-left-radius: 12px; border-top-right-radius: 12px;">
                        <h5 class="mb-0"><i class="fa-solid fa-upload"></i> Bài 2: Upload File Ajax</h5>
                    </div>
                    <div class="card-body">
                        <p class="text-muted">Chọn file và upload lên Server không cần tải lại trang.</p>
                        <div class="mb-3">
                            <input class="form-control" type="file" id="photo">
                        </div>
                        <button onclick="uploadBai2()" class="btn btn-outline-success w-100 mb-3 rounded-pill">
                            <i class="fa-solid fa-cloud-arrow-up"></i> Upload Ngay
                        </button>

                        <label class="fw-bold small text-uppercase text-muted">Kết quả:</label>
                        <div class="bg-light border rounded p-3 mt-2">
                            <pre id="result2" class="text-success m-0 fw-bold" style="min-height: 100px;">Waiting for upload...</pre>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        /* CODE JS GIỮ NGUYÊN */
        function loadBai1() {
            fetch('bai1/json').then(resp => resp.json()).then(data => {
                document.getElementById("result1").innerText = JSON.stringify(data, null, 2);
            }).catch(err => document.getElementById("result1").innerText = "Lỗi: " + err);
        }

        function uploadBai2() {
            var fileInput = document.getElementById("photo");
            if(fileInput.files.length === 0) { alert("Chưa chọn file!"); return; }
            var formData = new FormData();
            formData.append("photo", fileInput.files[0]);

            document.getElementById("result2").innerText = "Uploading...";

            fetch('bai2/upload', { method: 'POST', body: formData })
            .then(resp => resp.json()).then(data => {
                document.getElementById("result2").innerText = JSON.stringify(data, null, 2);
            }).catch(err => document.getElementById("result2").innerText = "Lỗi: " + err);
        }
    </script>
</body>
</html>