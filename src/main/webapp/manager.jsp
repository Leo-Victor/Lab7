<%@ page pageEncoding="utf-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="utf-8">
    <title>Quản lý nhân viên</title>
</head>
<body>
    <jsp:include page="_menu.jsp"/>

    <div class="container-fluid px-5">
        <h3 class="mb-4 text-center fw-bold text-secondary" style="letter-spacing: 1px;">QUẢN LÝ NHÂN VIÊN</h3>

        <div class="row g-4">
            <div class="col-lg-4">
                <div class="card shadow-sm border-0">
                    <div class="card-body p-4">
                        <h5 class="card-title mb-4 text-primary"><i class="fa-solid fa-user-pen"></i> Nhập liệu</h5>

                        <div class="form-floating mb-3">
                            <input id="id" class="form-control" placeholder="NV01">
                            <label for="id">Mã Nhân Viên</label>
                        </div>

                        <div class="form-floating mb-3">
                            <input id="name" class="form-control" placeholder="Tên">
                            <label for="name">Họ và Tên</label>
                        </div>

                        <div class="mb-3 p-2 bg-light rounded border">
                            <label class="d-block text-muted small mb-2">GIỚI TÍNH</label>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" id="male" name="gender" value="true" checked>
                                <label class="form-check-label text-primary fw-bold" for="male">Nam ♂</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" id="female" name="gender" value="false">
                                <label class="form-check-label text-danger fw-bold" for="female">Nữ ♀</label>
                            </div>
                        </div>

                        <div class="form-floating mb-4">
                            <input id="salary" type="number" class="form-control" placeholder="Lương">
                            <label for="salary">Lương ($)</label>
                        </div>

                        <div class="d-grid gap-2">
                            <div class="btn-group" role="group">
                                <button onclick="ctrl.create()" class="btn btn-primary"><i class="fa-solid fa-plus"></i> Thêm</button>
                                <button onclick="ctrl.update()" class="btn btn-warning text-white"><i class="fa-solid fa-pen"></i> Sửa</button>
                            </div>
                            <div class="btn-group" role="group">
                                <button onclick="ctrl.delete()" class="btn btn-danger"><i class="fa-solid fa-trash"></i> Xóa</button>
                                <button onclick="ctrl.reset()" class="btn btn-secondary"><i class="fa-solid fa-rotate-right"></i> Reset</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-lg-8">
                <div class="card shadow-sm border-0 h-100">
                    <div class="card-header bg-white border-bottom py-3">
                        <h5 class="mb-0 text-secondary"><i class="fa-solid fa-list-ul"></i> Danh sách hiện có</h5>
                    </div>
                    <div class="card-body p-0 table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="table-light text-secondary">
                                <tr>
                                    <th class="ps-4">MÃ NV</th>
                                    <th>HỌ TÊN</th>
                                    <th>GIỚI TÍNH</th>
                                    <th>LƯƠNG</th>
                                    <th class="text-center">TÙY CHỌN</th>
                                </tr>
                            </thead>
                            <tbody id="list" class="border-top-0">
                                </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        const API_URL = "employees";

        var ctrl = {
            setForm(data) {
                document.getElementById("id").value = data.id;
                document.getElementById("name").value = data.name;
                document.getElementById("salary").value = data.salary;
                document.getElementById(data.gender ? "male" : "female").checked = true;
            },
            getForm() {
                return {
                    id: document.getElementById("id").value,
                    name: document.getElementById("name").value,
                    gender: document.getElementById("male").checked,
                    salary: parseFloat(document.getElementById("salary").value)
                };
            },
            loadAll() {
                fetch(API_URL).then(r => r.json()).then(json => this.fillToTable(json));
            },
            fillToTable(list) {
                var rows = list.map(item => {
                    let genderBadge = item.gender
                        ? '<span class="badge bg-soft-primary text-primary border border-primary">Nam</span>'
                        : '<span class="badge bg-soft-danger text-danger border border-danger">Nữ</span>';

                    return `<tr>
                        <td class="ps-4 fw-bold text-muted">\${item.id}</td>
                        <td class="fw-bold text-dark">\${item.name}</td>
                        <td>\${genderBadge}</td>
                        <td class="text-success fw-bold">\${item.salary} $</td>
                        <td class="text-center">
                            <button class="btn btn-sm btn-light text-primary" onclick="ctrl.edit('\${item.id}')">
                                <i class="fa-solid fa-pen-to-square"></i> Chọn
                            </button>
                        </td>
                    </tr>`;
                });
                document.getElementById("list").innerHTML = rows.join("");
            },
            edit(id) {
                fetch(`\${API_URL}/\${id}`).then(r => r.json()).then(data => this.setForm(data));
            },
            create() {
                fetch(API_URL, { method: "POST", headers: {"Content-Type": "application/json"}, body: JSON.stringify(this.getForm()) })
                .then(() => { this.loadAll(); this.reset(); alert("Đã thêm!"); });
            },
            update() {
                let data = this.getForm();
                fetch(`\${API_URL}/\${data.id}`, { method: "PUT", headers: {"Content-Type": "application/json"}, body: JSON.stringify(data) })
                .then(() => { this.loadAll(); alert("Đã cập nhật!"); });
            },
            delete() {
                let id = document.getElementById("id").value;
                if(confirm("Xóa " + id + "?")) {
                    fetch(`\${API_URL}/\${id}`, { method: "DELETE" }).then(() => { this.loadAll(); this.reset(); });
                }
            },
            reset() {
                this.setForm({id: "", name: "", gender: true, salary: ""});
            }
        };
        ctrl.loadAll();
    </script>
</body>
</html>