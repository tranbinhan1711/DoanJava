<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<style>
/* Slideshow Custom Theme */
.carousel-indicators-custom button {
    background-color: #2C2C2C !important;
    border: 2px solid #8B0000 !important;
    width: 12px !important;
    height: 12px !important;
    border-radius: 50% !important;
    margin: 0 4px !important;
    transition: all 0.3s ease !important;
}
.carousel-indicators-custom .active {
    background-color: #8B0000 !important;
    border-color: #8B0000 !important;
    transform: scale(1.2);
}
.carousel-control-custom {
    background-color: rgba(10, 10, 10, 0.8) !important;
    border: 3px solid #8B0000 !important;
    width: 60px !important;
    height: 60px !important;
    border-radius: 50% !important;
    top: 50% !important;
    transform: translateY(-50%) !important;
    transition: all 0.3s ease !important;
}
.carousel-control-prev.carousel-control-custom {
    left: 100px !important;
}
.carousel-control-next.carousel-control-custom {
    right: 100px !important;
}
.carousel-control-custom:hover {
    background-color: #8B0000 !important;
    border-color: #8B0000 !important;
    transform: translateY(-50%) scale(1.1) !important;
}
.slideshow-text-custom h5 {
    color: #F5F5F5 !important;
    font-size: 1.8rem !important;
    font-weight: 700 !important;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.8) !important;
    margin-bottom: 10px !important;
}
.slideshow-text-custom p {
    color: #F5F5F5 !important;
    font-size: 1.2rem !important;
    font-weight: 500 !important;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.8) !important;
    opacity: 0.95 !important;
}
.carousel-control-prev-icon,
.carousel-control-next-icon {
    filter: brightness(0) invert(1) !important; /* Icon điều hướng trắng */
}
</style>

<!-- Image Slideshow -->
<div id="productSlideshow" class="carousel slide" data-bs-ride="carousel">
    <div class="carousel-indicators carousel-indicators-custom">
        <button type="button" data-bs-target="#productSlideshow" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
        <button type="button" data-bs-target="#productSlideshow" data-bs-slide-to="1" aria-label="Slide 2"></button>
        <button type="button" data-bs-target="#productSlideshow" data-bs-slide-to="2" aria-label="Slide 3"></button>
        <button type="button" data-bs-target="#productSlideshow" data-bs-slide-to="3" aria-label="Slide 4"></button>
        <button type="button" data-bs-target="#productSlideshow" data-bs-slide-to="4" aria-label="Slide 5"></button>
    </div>
    <div class="carousel-inner">
        <div class="carousel-item active">
            <div class="d-flex align-items-center justify-content-center" style="min-height: 400px;">
                <div class="me-4">
                    <img src="assets/images/honda/xe%20ga/vario%20160.png" alt="Honda Vario 160" style="height: 250px; width: 250px; object-fit: contain;">
                </div>
                <div class="text-center slideshow-text-custom" style="max-width: 300px;">
                    <h5>Honda Vario 160</h5>
                    <p>Xe ga hiện đại, tiết kiệm nhiên liệu</p>
                </div>
            </div>
        </div>
        <div class="carousel-item">
            <div class="d-flex align-items-center justify-content-center" style="min-height: 400px;">
                <div class="me-4">
                    <img src="assets/images/yamaha/xe%20th%E1%BB%83%20thao/exciter%20155%20vva.png" alt="Yamaha Exciter 155 VVA" style="height: 250px; width: 250px; object-fit: contain;">
                </div>
                <div class="text-center slideshow-text-custom" style="max-width: 300px;">
                    <h5>Yamaha Exciter 155 VVA</h5>
                    <p>Xe thể thao mạnh mẽ, đẳng cấp</p>
                </div>
            </div>
        </div>
        <div class="carousel-item">
            <div class="d-flex align-items-center justify-content-center" style="min-height: 400px;">
                <div class="me-4">
                    <img src="assets/images/yamaha/xe%20th%E1%BB%83%20thao/yzf%20r3.png" alt="Yamaha YZF-R3" style="height: 250px; width: 250px; object-fit: contain;">
                </div>
                <div class="text-center slideshow-text-custom" style="max-width: 300px;">
                    <h5>Yamaha YZF-R3</h5>
                    <p>Xe thể thao phân khối lớn, hiệu năng cao</p>
                </div>
            </div>
        </div>
        <div class="carousel-item">
            <div class="d-flex align-items-center justify-content-center" style="min-height: 400px;">
                <div class="me-4">
                    <img src="assets/images/xedien/theons.png" alt="Theon S" style="height: 250px; width: 250px; object-fit: contain;">
                </div>
                <div class="text-center slideshow-text-custom" style="max-width: 300px;">
                    <h5>Theon S</h5>
                    <p>Xe điện thông minh, thân thiện môi trường</p>
                </div>
            </div>
        </div>
        <div class="carousel-item">
            <div class="d-flex align-items-center justify-content-center" style="min-height: 400px;">
                <div class="me-4">
                    <img src="assets/images/honda/xe%20ga/sh125i.png" alt="Honda SH125i" style="height: 250px; width: 250px; object-fit: contain;">
                </div>
                <div class="text-center slideshow-text-custom" style="max-width: 300px;">
                    <h5>Honda SH125i</h5>
                    <p>Xe ga cao cấp, sang trọng</p>
                </div>
            </div>
        </div>
    </div>
    <button class="carousel-control-prev carousel-control-custom" type="button" data-bs-target="#productSlideshow" data-bs-slide="prev">
        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
        <span class="visually-hidden">Previous</span>
    </button>
    <button class="carousel-control-next carousel-control-custom" type="button" data-bs-target="#productSlideshow" data-bs-slide="next">
        <span class="carousel-control-next-icon" aria-hidden="true"></span>
        <span class="visually-hidden">Next</span>
    </button>
</div>