<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<style>
/* Body Custom Theme */
body {
    background-color: #0A0A0A !important;
    color: #F5F5F5 !important;
    font-family: 'Arial', sans-serif;
}

.card-custom {
    background-color: #2C2C2C !important;
    border: 2px solid #8B0000 !important;
    border-radius: 10px !important;
    transition: all 0.3s ease !important;
    box-shadow: 0 4px 8px rgba(213, 1, 29, 0.2) !important;
}

.card-custom:hover {
    transform: translateY(-8px) !important;
    box-shadow: 0 12px 25px rgba(213, 1, 29, 0.4) !important;
    border-color: #8B0000 !important;
}

.card-title-custom {
    color: #F5F5F5 !important;
    font-weight: 700 !important;
    font-size: 1.2rem !important;
}

.card-text-custom {
    color: #F5F5F5 !important;
    opacity: 0.9 !important;
    font-weight: 500 !important;
}

.btn-custom-danger {
    background-color: #8B0000 !important;
    border-color: #8B0000 !important;
    color: #F5F5F5 !important;
    font-weight: 600 !important;
    border-radius: 5px !important;
    transition: all 0.3s ease !important;
}

.btn-custom-danger:hover {
    background-color: #8B0000 !important;
    border-color: #8B0000 !important;
    transform: translateY(-2px) !important;
    box-shadow: 0 4px 12px rgba(213, 1, 29, 0.4) !important;
}

.header-custom h3 {
    color: #F5F5F5 !important;
    font-weight: 700 !important;
    text-shadow: 1px 1px 2px rgba(213, 1, 29, 0.3) !important;
    border-bottom: 2px solid #8B0000 !important;
    padding-bottom: 10px !important;
}

/* Badge */
.badge-custom {
    background-color: #8B0000 !important;
    color: #F5F5F5 !important;
    font-weight: 600 !important;
}

/* Card Footer */
.card-footer-custom {
    background-color: rgba(213, 1, 29, 0.1) !important;
    border-top: 1px solid #8B0000 !important;
}
</style>

<c:choose>
    <c:when test="${id_category != null}">
        <!-- Show products for selected category -->
        <section>
            <div class="container my-5">
                <header class="mb-4">
                    <h3 class="header-custom">${selectedCategory.name}</h3>
                </header>
                <div class="row">
                    <c:forEach items="${listProduct}" var="p">
                        <div class="col-lg-3 col-md-6 d-flex">
                            <div class="card card-custom w-100 my-2">
                                <img src="assets/images/${p.image}" class="card-img-top" style="aspect-ratio: 1/1; object-fit: contain;" alt="${p.name}"/>
                                <div class="card-body d-flex flex-column">
                                    <h5 class="card-title-custom">${p.name}</h5>
                                    <p class="card-text-custom"><fmt:formatNumber value="${p.price}" type="number" maxFractionDigits="0"/> VNĐ</p>
                                    <div class="card-footer card-footer-custom d-flex align-items-end pt-3 px-0 pb-0 mt-auto">
                                        <c:choose>
                                            <c:when test="${user==null}">
                                                <a href="<c:url value='/login'/>" class="btn btn-custom-danger shadow-0 me-1">Add to cart</a>
                                            </c:when>
                                            <c:otherwise>
                                                <a href="home?id_product=${p.id}&id_category=${id_category}" class="btn btn-custom-danger shadow-0 me-1">Add to cart</a>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </section>
    </c:when>
    <c:otherwise>
        <!-- Show all categories with their products -->
        <c:if test="${empty listProduct}">
            <div class="container my-5">
                <div class="alert alert-warning">
                    <p>Không có sản phẩm nào. Vui lòng kiểm tra database.</p>
                </div>
            </div>
        </c:if>
        <c:forEach items="${listCategory}" var="c">
            <section>
                <div class="container my-5">
                    <header class="mb-4">
                        <h3 class="header-custom">${c.name}</h3>
                    </header>
                    <div class="row">
                        <c:forEach items="${listProduct}" var="p">
                            <c:if test="${c.id == p.id_category}">
                                <div class="col-lg-3 col-md-6 d-flex">
                                    <div class="card card-custom w-100 my-2 shadow-2-strong">
                                        <img src="assets/images/${p.image}" class="card-img-top" style="aspect-ratio: 1/1; object-fit: contain;" alt="${p.name}"/>
                                        <div class="card-body d-flex flex-column">
                                            <h5 class="card-title-custom">${p.name}</h5>
                                            <p class="card-text-custom"><fmt:formatNumber value="${p.price}" type="number" maxFractionDigits="0"/> VNĐ</p>
                                            <div class="card-footer card-footer-custom d-flex align-items-end pt-3 px-0 pb-0 mt-auto">
                                                <c:choose>
                                                    <c:when test="${user==null}">
                                                        <a href="<c:url value='/login'/>" class="btn btn-custom-danger shadow-0 me-1">Add to cart</a>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <a href="home?id_product=${p.id}&id_category=${c.id}"
                                                           class="btn btn-custom-danger shadow-0 me-1">
                                                            Add to cart
                                                        </a>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:if>
                        </c:forEach>
                    </div>
                </div>
            </section>
        </c:forEach>
    </c:otherwise>
</c:choose>