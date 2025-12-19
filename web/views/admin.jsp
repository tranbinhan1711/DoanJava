<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<c:import url="../inc/header.jsp" />
<c:import url="../inc/navbar.jsp" />

<style>
/* Admin Page Theme */
.admin-container {
    background-color: #0A0A0A !important;
    min-height: 100vh !important;
    padding: 30px 0 !important;
}

.admin-card {
    background-color: #2C2C2C !important;
    border: 2px solid #8B0000 !important;
    border-radius: 15px !important;
    padding: 25px !important;
    margin-bottom: 20px !important;
}

.admin-title {
    color: #F5F5F5 !important;
    font-weight: 700 !important;
    border-bottom: 2px solid #8B0000 !important;
    padding-bottom: 10px !important;
    margin-bottom: 20px !important;
}

.admin-form-label {
    color: #F5F5F5 !important;
    font-weight: 600 !important;
    margin-bottom: 5px !important;
}

.admin-form-input {
    background-color: #1a1a1a !important;
    border: 2px solid #8B0000 !important;
    color: #F5F5F5 !important;
    border-radius: 5px !important;
    padding: 10px !important;
}

.admin-form-input:focus {
    background-color: #1a1a1a !important;
    border-color: #8B0000 !important;
    box-shadow: 0 0 0 0.2rem rgba(255, 54, 54, 0.25) !important;
    color: #F5F5F5 !important;
}

.admin-btn {
    background-color: #8B0000 !important;
    border-color: #8B0000 !important;
    color: #F5F5F5 !important;
    font-weight: 600 !important;
    padding: 10px 20px !important;
    border-radius: 5px !important;
    transition: all 0.3s ease !important;
}

.admin-btn:hover {
    background-color: #A00000 !important;
    transform: translateY(-2px) !important;
    box-shadow: 0 4px 12px rgba(213, 1, 29, 0.4) !important;
}

.admin-btn-danger {
    background-color: #DC3545 !important;
    border-color: #DC3545 !important;
}

.admin-btn-danger:hover {
    background-color: #C82333 !important;
}

.admin-table {
    color: #F5F5F5 !important;
    background-color: #1a1a1a !important;
}

.admin-table thead {
    background-color: #8B0000 !important;
    color: #F5F5F5 !important;
}

.admin-table tbody tr {
    border-bottom: 1px solid #8B0000 !important;
}

.admin-table tbody tr:hover {
    background-color: #2C2C2C !important;
}

.alert-message {
    padding: 15px !important;
    border-radius: 5px !important;
    margin-bottom: 20px !important;
}

.alert-success {
    background-color: #28a745 !important;
    color: #F5F5F5 !important;
    border: 1px solid #28a745 !important;
}

.alert-error {
    background-color: #DC3545 !important;
    color: #F5F5F5 !important;
    border: 1px solid #DC3545 !important;
}
</style>

<div class="admin-container">
    <div class="container">
        <h1 class="admin-title">Quản Lý Sản Phẩm</h1>

        <!-- Messages -->
        <c:if test="${not empty sessionScope.message}">
            <div class="alert-message alert-success">
                <strong>Thành công!</strong> ${sessionScope.message}
            </div>
            <c:remove var="message" scope="session"/>
        </c:if>
        <c:if test="${not empty sessionScope.error}">
            <div class="alert-message alert-error">
                <strong>Lỗi!</strong> ${sessionScope.error}
            </div>
            <c:remove var="error" scope="session"/>
        </c:if>

        <!-- Form Thêm/Sửa Sản Phẩm -->
        <div class="admin-card">
            <h3 class="admin-title">${empty editProduct ? 'Thêm Sản Phẩm Mới' : 'Sửa Sản Phẩm'}</h3>
            <form action="admin" method="post" enctype="multipart/form-data">
                <c:if test="${not empty editProduct}">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="id" value="${editProduct.id}">
                </c:if>
                <c:if test="${empty editProduct}">
                    <input type="hidden" name="action" value="add">
                </c:if>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="admin-form-label">Tên Sản Phẩm</label>
                        <input type="text" name="name" class="form-control admin-form-input" 
                               value="${editProduct.name}" required>
                    </div>
                    <div class="col-md-6">
                        <label class="admin-form-label">Danh Mục</label>
                        <select name="id_category" class="form-control admin-form-input" required>
                            <option value="">-- Chọn danh mục --</option>
                            <c:forEach items="${listCategory}" var="cat">
                                <option value="${cat.id}" ${editProduct.id_category == cat.id ? 'selected' : ''}>
                                    ${cat.name}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                </div>

                <div class="row mb-3">
                    <div class="col-md-4">
                        <label class="admin-form-label">Giá (VNĐ)</label>
                        <input type="number" name="price" class="form-control admin-form-input" 
                               value="${editProduct.price}" step="0.01" min="0" required>
                    </div>
                    <div class="col-md-4">
                        <label class="admin-form-label">Số Lượng</label>
                        <input type="number" name="quantity" class="form-control admin-form-input" 
                               value="${editProduct.quantity}" min="0" required>
                    </div>
                    <div class="col-md-4">
                        <label class="admin-form-label">Ảnh Sản Phẩm</label>
                        <input type="file" name="imageFile" class="form-control admin-form-input" 
                               accept="image/*" ${empty editProduct ? 'required' : ''}>
                        <small style="color: #CCCCCC; font-size: 0.85rem;">
                            ${not empty editProduct ? 'Để trống nếu giữ ảnh cũ' : 'Chọn file ảnh (jpg, png, gif)'}
                        </small>
                        <c:if test="${not empty editProduct}">
                            <div class="mt-2">
                                <small style="color: #F5F5F5;">Ảnh hiện tại:</small><br>
                                <img src="assets/images/${editProduct.image}" alt="Current image" 
                                     style="max-width: 100px; max-height: 100px; margin-top: 5px; border: 1px solid #8B0000;">
                            </div>
                        </c:if>
                    </div>
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="admin-form-label">Trạng Thái</label>
                        <div class="form-check mt-2">
                            <input type="checkbox" name="status" class="form-check-input" 
                                   ${editProduct.status ? 'checked' : ''} value="true">
                            <label class="form-check-label admin-form-label">Kích hoạt</label>
                        </div>
                    </div>
                </div>

                <div class="d-flex gap-2">
                    <button type="submit" class="admin-btn">
                        ${empty editProduct ? 'Thêm Sản Phẩm' : 'Cập Nhật'}
                    </button>
                    <c:if test="${not empty editProduct}">
                        <a href="admin" class="admin-btn" style="text-decoration: none; display: inline-block;">
                            Hủy
                        </a>
                    </c:if>
                </div>
            </form>
        </div>

        <!-- Danh Sách Sản Phẩm -->
        <div class="admin-card">
            <h3 class="admin-title">Danh Sách Sản Phẩm</h3>
            <div class="table-responsive">
                <table class="table admin-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Ảnh</th>
                            <th>Tên Sản Phẩm</th>
                            <th>Danh Mục</th>
                            <th>Giá</th>
                            <th>Số Lượng</th>
                            <th>Trạng Thái</th>
                            <th>Thao Tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:if test="${empty listProduct}">
                            <tr>
                                <td colspan="8" class="text-center" style="color: #F5F5F5;">Không có sản phẩm nào</td>
                            </tr>
                        </c:if>
                        <c:forEach items="${listProduct}" var="p">
                            <tr>
                                <td>${p.id}</td>
                                <td>
                                    <img src="assets/images/${p.image}" alt="${p.name}" 
                                         style="width: 50px; height: 50px; object-fit: contain;">
                                </td>
                                <td>${p.name}</td>
                                <td>
                                    <c:forEach items="${listCategory}" var="cat">
                                        <c:if test="${cat.id == p.id_category}">${cat.name}</c:if>
                                    </c:forEach>
                                </td>
                                <td><fmt:formatNumber value="${p.price}" type="number" maxFractionDigits="0"/> VNĐ</td>
                                <td>${p.quantity}</td>
                                <td>${p.status ? 'Kích hoạt' : 'Tắt'}</td>
                                <td>
                                    <div class="d-flex gap-2">
                                        <a href="admin?id=${p.id}" class="admin-btn" style="text-decoration: none; padding: 5px 15px; font-size: 0.9rem;">
                                            Sửa
                                        </a>
                                        <form action="admin" method="post" style="display: inline;">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="id" value="${p.id}">
                                            <button type="submit" class="admin-btn admin-btn-danger" 
                                                    onclick="return confirm('Bạn có chắc muốn xóa sản phẩm này?')"
                                                    style="padding: 5px 15px; font-size: 0.9rem;">
                                                Xóa
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<c:import url="../inc/footer.jsp" />

