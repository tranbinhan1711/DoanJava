<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<style>
/* Custom Red Black Theme for Cart */
body {
    background-color: #0A0A0A !important;
    color: #F5F5F5 !important;
}

.cart-section {
    background-color: #0A0A0A !important;
    color: #F5F5F5 !important;
}

.cart-main-card {
    background-color: #2C2C2C !important;
    border: 2px solid #8B0000 !important;
    border-radius: 15px !important;
    box-shadow: 0 8px 25px rgba(213, 1, 29, 0.3) !important;
}

.cart-product-card {
    background-color: #1a1a1a !important;
    border: 1px solid #8B0000 !important;
    border-radius: 10px !important;
}

.cart-payment-card {
    background-color: #2C2C2C !important;
    border: 2px solid #8B0000 !important;
    border-radius: 15px !important;
    box-shadow: 0 8px 25px rgba(213, 1, 29, 0.3) !important;
    color: #F5F5F5 !important;
}

.cart-text {
    color: #F5F5F5 !important;
}

.cart-link {
    color: #8B0000 !important;
    text-decoration: none !important;
    transition: color 0.3s ease !important;
}

.cart-link:hover {
    color: #8B0000 !important;
}

.cart-input {
    background-color: #1a1a1a !important;
    border: 2px solid #8B0000 !important;
    color: #F5F5F5 !important;
    border-radius: 5px !important;
}

.cart-input:focus {
    background-color: #1a1a1a !important;
    border-color: #8B0000 !important;
    box-shadow: 0 0 0 0.2rem rgba(255, 54, 54, 0.25) !important;
    color: #F5F5F5 !important;
}

.cart-form-label {
    color: #F5F5F5 !important;
    font-weight: 600 !important;
}

.btn-info {
    background-color: #8B0000 !important;
    border-color: #8B0000 !important;
    color: #F5F5F5 !important;
    font-weight: 700 !important;
    transition: all 0.3s ease !important;
}

.btn-info:hover {
    background-color: #8B0000 !important;
    border-color: #8B0000 !important;
    transform: translateY(-2px) !important;
    box-shadow: 0 6px 15px rgba(213, 1, 29, 0.4) !important;
}

.cart-quantity-input {
    background-color: #1a1a1a !important;
    border: 1px solid #8B0000 !important;
    color: #F5F5F5 !important;
    text-align: center !important;
    border-radius: 3px !important;
    width: 60px !important;
    padding: 5px !important;
}

.cart-product-card .card-body {
    padding: 15px !important;
    overflow: hidden !important;
}

.cart-product-info {
    flex: 1 !important;
    min-width: 0 !important;
    margin-right: 15px !important;
}

.cart-product-name {
    font-size: 1rem !important;
    white-space: nowrap !important;
    overflow: hidden !important;
    text-overflow: ellipsis !important;
    max-width: 100% !important;
}

.cart-product-actions {
    display: flex !important;
    align-items: center !important;
    gap: 10px !important;
    flex-shrink: 0 !important;
}

.cart-price-section {
    min-width: 150px !important;
    text-align: right !important;
    white-space: nowrap !important;
}

.cart-action-buttons {
    display: flex !important;
    gap: 5px !important;
}

.cart-icon-button {
    background: none !important;
    border: none !important;
    padding: 5px !important;
    cursor: pointer !important;
    transition: all 0.2s ease !important;
    display: inline-flex !important;
    align-items: center !important;
    justify-content: center !important;
}

.cart-icon-button:hover {
    transform: scale(1.2) !important;
    opacity: 0.8 !important;
}

.cart-icon-button img {
    display: block !important;
    width: 18px !important;
    height: 18px !important;
    object-fit: contain !important;
    /* Bỏ filter để icon hiển thị đúng màu gốc */
    filter: none !important;
}


.text-muted {
    color: #F5F5F5 !important;
}

/* Placeholder text color */
.cart-input::placeholder {
    color: #CCCCCC !important;
    opacity: 0.7 !important;
}

/* All text should be white */
p, h5, h4, h3, h2, h1, label, span, div {
    color: #F5F5F5 !important;
}

/* Small text */
.small {
    color: #F5F5F5 !important;
}

hr {
    border-color: #8B0000 !important;
    opacity: 0.3 !important;
}
</style>

<section class="h-100 h-custom cart-section">
    <div class="container py-5 h-100">
        <div class="row d-flex justify-content-center align-items-center h-100">
            <div class="col">
                <div class="card cart-main-card">
                    <div class="card-body p-4">

                        <div class="row">

                            <div class="col-lg-7">
                                <h5 class="mb-3">
                                    <a href="home" class="cart-link me-3"><i
                                            class="fas fa-long-arrow-alt-left me-2"></i>Continue shopping</a>
                                    <a href="cart?clear=OK" class="cart-link"><i
                                            class="fas fa-long-arrow-alt-left me-2"></i>Empty cart</a>
                                </h5>
                                <hr>

                                <div class="d-flex justify-content-between align-items-center mb-4">
                                    <div>
                                        <p class="mb-1 cart-text">Shopping cart</p>
                                        <p class="mb-0 cart-text">You have ${cart.size()} items in your cart</p>
                                    </div>
                                    <div>
                                        <p class="mb-0"><span class="text-muted">Sort by:</span> <a href="#!"
                                                                                                    class="cart-link">price <i class="fas fa-angle-down mt-1"></i></a></p>
                                    </div>
                                </div>
                                <c:set var="total" value="0"></c:set>
                                <c:forEach items="${cart}" var="product">
                                    <div class="card cart-product-card mb-3">
                                        <div class="card-body">
                                            <div class="d-flex justify-content-between align-items-center flex-wrap">
                                                <!-- Product Info (Image + Name) -->
                                                <div class="d-flex align-items-center cart-product-info">
                                                    <div class="flex-shrink-0 me-3">
                                                        <img
                                                            src="assets/images/${product.image}"
                                                            class="img-fluid rounded-3" alt="Shopping item" style="width: 65px; height: 65px; object-fit: contain;">
                                                    </div>
                                                    <div class="flex-grow-1" style="min-width: 0;">
                                                        <h5 class="cart-text cart-product-name mb-0">${product.name}</h5>
                                                    </div>
                                                </div>
                                                
                                                <!-- Actions (Quantity + Price + Buttons) -->
                                                <div class="cart-product-actions">
                                                    <form action="cart" method="post" class="d-flex align-items-center gap-2">
                                                        <input type="hidden" name="id_product" value="${product.id}">
                                                        
                                                        <!-- Quantity Input -->
                                                        <div>
                                                            <input type="text" name="quantity" value="${product.quantity}" class="cart-quantity-input" style="width: 60px;">
                                                        </div>
                                                        
                                                        <!-- Price -->
                                                        <div class="cart-price-section">
                                                            <h5 class="mb-0" style="font-size: 0.95rem;"><fmt:formatNumber value="${product.price}" type="number" maxFractionDigits="0"/> VNĐ</h5>
                                                        </div>
                                                        
                                                        <!-- Action Buttons -->
                                                        <div class="cart-action-buttons">
                                                            <button type="submit" name="action" value="update" class="cart-icon-button" title="Update">
                                                                <img src="./assets/icon/update.png" width="16" height="16" />
                                                            </button>
                                                            <button type="submit" name="action" value="delete" class="cart-icon-button" title="Delete">
                                                                <img src="./assets/icon/delete.png" width="16" height="16" />
                                                            </button>
                                                        </div>
                                                    </form>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <c:set var="total" value="${total + product.quantity*product.price}"></c:set>
                                </c:forEach>


                            </div>
                            <div class="col-lg-5">

                                <div class="card cart-payment-card rounded-3">
                                    <div class="card-body">
                                        <div class="d-flex justify-content-between align-items-center mb-4">
                                            <h5 class="mb-0">Card details</h5>
                                            <img src="https://mdbcdn.b-cdn.net/img/Photos/Avatars/avatar-6.webp"
                                                 class="img-fluid rounded-3" style="width: 45px;" alt="Avatar">
                                        </div>

                                        <p class="small mb-2">Card type</p>
                                        <a href="#!" type="submit" class="text-white"><i
                                                class="fab fa-cc-mastercard fa-2x me-2">
                                                <img src="./assets/icon/mastercard.png" width="40" height="40" />
                                            </i></a>
                                        <a href="#!" type="submit" class="text-white"><i
                                                class="fab fa-cc-mastercard fa-2x me-2">
                                                <img src="./assets/icon/vietinbank.png" width="40" height="40" />
                                            </i></a>
                                        <a href="#!" type="submit" class="text-white"><i
                                                class="fab fa-cc-visa fa-2x me-2">
                                                <img src="./assets/icon/vietcombank.png" width="40" height="40" />
                                            </i></a>
                                        <a href="#!" type="submit" class="text-white"><i
                                                class="fab fa-cc-amex fa-2x me-2">
                                                <img src="./assets/icon/donga.png" width="40" height="40" />
                                            </i></a>
                                        <a href="#!" type="submit" class="text-white"><i class="fab fa-cc-paypal fa-2x"></i></a>

                                        <form id="checkoutForm" action="cart" method="POST" class="mt-4" onsubmit="return validateCheckout()">
                                            <input type="hidden" name="action" value="checkout">
                                            
                                            <div data-mdb-input-init class="form-outline mb-4">
                                                <input type="text" id="typeName" name="cardholderName" class="form-control cart-input form-control-lg" size="17"
                                                       placeholder="Cardholder's Name" required />
                                                <label class="cart-form-label" for="typeName">Cardholder's Name *</label>
                                            </div>

                                            <div data-mdb-input-init class="form-outline mb-4">
                                                <input type="text" id="typeText" name="cardNumber" class="form-control cart-input form-control-lg" size="17"
                                                       placeholder="1234 5678 9012 3457" minlength="16" maxlength="19" required 
                                                       pattern="[0-9\s]{16,19}" />
                                                <label class="cart-form-label" for="typeText">Card Number *</label>
                                            </div>

                                            <div class="row mb-4">
                                                <div class="col-md-6">
                                                    <div data-mdb-input-init class="form-outline">
                                                        <input type="text" id="typeExp" name="expiration" class="form-control cart-input form-control-lg"
                                                               placeholder="MM/YYYY" size="7" minlength="7" maxlength="7" required
                                                               pattern="(0[1-9]|1[0-2])\/[0-9]{4}" />
                                                        <label class="cart-form-label" for="typeExp">Expiration *</label>
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <div data-mdb-input-init class="form-outline">
                                                        <input type="password" id="typeCvv" name="cvv" class="form-control cart-input form-control-lg"
                                                               placeholder="&#9679;&#9679;&#9679;" size="1" minlength="3" maxlength="3" required
                                                               pattern="[0-9]{3}" />
                                                        <label class="cart-form-label" for="typeCvv">CVV *</label>
                                                    </div>
                                                </div>
                                            </div>

                                        <hr class="my-4">

                                        <div class="d-flex justify-content-between">
                                            <p class="mb-2 cart-text">Subtotal</p>
                                            <p class="mb-2 cart-text"><fmt:formatNumber value="${total}" type="number" maxFractionDigits="0"/> VNĐ</p>
                                        </div>

                                        <div class="d-flex justify-content-between">
                                            <p class="mb-2 cart-text">Shipping</p>
                                            <p class="mb-2 cart-text"><fmt:formatNumber value="${total*0.1}" type="number" maxFractionDigits="0"/> VNĐ</p>
                                        </div>

                                        <div class="d-flex justify-content-between mb-4">
                                            <p class="mb-2 cart-text">Total(Incl. taxes)</p>
                                            <p class="mb-2 cart-text"><fmt:formatNumber value="${total*1.1}" type="number" maxFractionDigits="0"/> VNĐ</p>
                                        </div>

                                        <button type="submit" form="checkoutForm" data-mdb-button-init data-mdb-ripple-init class="btn btn-info btn-block btn-lg">
                                            <div class="d-flex justify-content-between">
                                                <span>Checkout <i class="fas fa-long-arrow-alt-right ms-2"></i></span>
                                                <span><fmt:formatNumber value="${total*1.1}" type="number" maxFractionDigits="0"/> VNĐ</span>
                                            </div>
                                        </button>

                                    </div>
                                </div>

                            </div>

                        </div>

                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<script>
function validateCheckout() {
    const cardholderName = document.getElementById('typeName').value.trim();
    const cardNumber = document.getElementById('typeText').value.trim().replace(/\s/g, '');
    const expiration = document.getElementById('typeExp').value.trim();
    const cvv = document.getElementById('typeCvv').value.trim();
    
    if (!cardholderName) {
        alert('Vui lòng nhập tên chủ thẻ!');
        return false;
    }
    
    if (!cardNumber || cardNumber.length < 16) {
        alert('Vui lòng nhập số thẻ hợp lệ (tối thiểu 16 số)!');
        return false;
    }
    
    if (!expiration || !/^(0[1-9]|1[0-2])\/[0-9]{4}$/.test(expiration)) {
        alert('Vui lòng nhập ngày hết hạn đúng định dạng MM/YYYY!');
        return false;
    }
    
    if (!cvv || cvv.length !== 3) {
        alert('Vui lòng nhập CVV (3 chữ số)!');
        return false;
    }
    
    return true;
}
</script>