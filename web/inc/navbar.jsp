<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="data.utils.API"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<style>
/* Custom Red Black Theme - Power, Speed, Strength */
.navbar-custom {
    background-color: #0A0A0A !important;
    border-bottom: 3px solid #8B0000 !important;
    box-shadow: 0 2px 10px rgba(213, 1, 29, 0.3);
}
.nav-link-custom {
    color: #F5F5F5 !important;
    font-weight: 600;
    transition: all 0.3s ease;
}
.nav-link-custom:hover {
    color: #8B0000 !important;
    text-shadow: 0 0 8px rgba(255, 54, 54, 0.5);
}
.btn-custom {
    background-color: #8B0000 !important;
    border-color: #8B0000 !important;
    color: #F5F5F5 !important;
    font-weight: 600;
    transition: all 0.3s ease;
}
.btn-custom:hover {
    background-color: #8B0000 !important;
    border-color: #8B0000 !important;
    transform: translateY(-2px);
    box-shadow: 0 4px 15px rgba(213, 1, 29, 0.4);
}
.search-input-custom {
    background-color: #2C2C2C !important;
    border: 2px solid #8B0000 !important;
    color: #F5F5F5 !important;
}
.search-input-custom:focus {
    background-color: #2C2C2C !important;
    border-color: #8B0000 !important;
    box-shadow: 0 0 0 0.2rem rgba(255, 54, 54, 0.25) !important;
}
.search-input-custom::placeholder {
    color: #CCCCCC !important;
}
.cart-icon-custom {
    filter: brightness(0) invert(1) !important; /* Icon giỏ hàng trắng */
}
.nav-link-custom {
    color: #F5F5F5 !important;
    font-weight: 600 !important;
}
.dropdown-menu {
    background-color: #2C2C2C !important;
    border: 1px solid #8B0000 !important;
}
.dropdown-item {
    color: #F5F5F5 !important;
}
.dropdown-item:hover {
    background-color: #8B0000 !important;
    color: #F5F5F5 !important;
}
</style>

<nav class="navbar navbar-expand-lg navbar-custom sticky-top">
    <div class="container-fluid d-lg-flex justify-content-lg-between align-items-lg-center px-lg-5">

        <!-- LEFT SECTION: LOGO + HOME + CATEGORY -->
        <div class="d-flex align-items-center">
            <!-- LOGO -->
            <a class="navbar-brand me-4" href="home">
                <img src="assets/icon/logo.png" alt="Logo" width="40" height="40" class="d-inline-block align-text-top">
            </a>

            <!-- HOME & CATEGORY (visible on desktop) -->
            <div class="d-none d-lg-flex align-items-center">
                <a class="nav-link nav-link-custom me-4 fw-semibold" href="home">Home</a>

                <!-- CATEGORY DROPDOWN -->
                <div class="dropdown">
                    <a class="nav-link dropdown-toggle nav-link-custom fw-semibold" href="#" role="button"
                       data-bs-toggle="dropdown" aria-expanded="false">
                        Category
                    </a>
                    <ul class="dropdown-menu">
                        <c:forEach items="${listCategory}" var="c">
                            <li>
                                <a class="dropdown-item" href="home?id_category=${c.id}">
                                    ${c.name}
                                </a>
                            </li>
                        </c:forEach>
                    </ul>
                </div>
            </div>
        </div>

        <!-- CENTER SECTION: SEARCH (on desktop) -->
        <div class="d-none d-lg-flex justify-content-center align-items-center flex-grow-0" style="margin-top: 10px;">
            <form class="d-flex align-items-center" role="search" method="GET" action="home" style="max-width: 2000px; height: 38px;">
                <input class="form-control search-input-custom me-3" type="search" name="search" 
                       placeholder="Tìm kiếm theo tên xe..." aria-label="Search" 
                       value="${param.search}" style="width: 500px; height: 38px;">
                <button class="btn btn-custom" type="submit" style="width: 80px; height: 38px;">Search</button>
            </form>
        </div>

        <!-- RIGHT SECTION: ACCOUNT + CART -->
        <div class="d-flex align-items-center">
            <!-- LOGIN | HELLO USER -->
            <c:choose>
                <c:when test="${user == null}">
                    <a class="nav-link nav-link-custom me-4 d-none d-lg-block fw-semibold" href="<c:url value='/login'/>">Login</a>
                </c:when>
                <c:otherwise>
                    <div class="dropdown me-4 d-none d-lg-block">
                        <a class="nav-link dropdown-toggle nav-link-custom fw-semibold" href="#" role="button"
                           data-bs-toggle="dropdown" aria-expanded="false">
                            Hi
                            <c:set var="s" value="${user.getName()}" />
                            <%
                                String name = (String) pageContext.getAttribute("s");
                                out.print(API.getName(name));
                            %>
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="#">Profile</a></li>
                            <li><a class="dropdown-item" href="<c:url value='/logout'/>">Logout</a></li>
                        </ul>
                    </div>
                </c:otherwise>
            </c:choose>

            <!-- CART -->
            <a class="nav-link position-relative ms-2" href="cart">
                <img src="assets/icon/cart.png" width="30" height="30" alt="Cart" style="filter: brightness(0) invert(1);">
                <c:if test="${cart != null && cart.size() > 0}">
                    <span class="badge badge-custom position-absolute top-0 start-100 translate-middle">${cart.size()}</span>
                </c:if>
            </a>
        </div>
    </div>
</nav>
