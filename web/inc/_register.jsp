<style>
    /* Custom Red Black Theme for Register */
    body {
        background-color: #0A0A0A !important;
        color: #F5F5F5 !important;
    }

    .register-card {
        background-color: #2C2C2C !important;
        border: 2px solid #8B0000 !important;
        border-radius: 15px !important;
        box-shadow: 0 8px 25px rgba(213, 1, 29, 0.3) !important;
    }

    .form-control {
        background-color: #1a1a1a !important;
        border: 2px solid #8B0000 !important;
        color: #F5F5F5 !important;
        border-radius: 8px !important;
    }

    .form-control:focus {
        background-color: #1a1a1a !important;
        border-color: #8B0000 !important;
        box-shadow: 0 0 0 0.2rem rgba(255, 54, 54, 0.25) !important;
        color: #F5F5F5 !important;
    }

    .form-label {
        color: #F5F5F5 !important;
        font-weight: 600 !important;
    }

    .btn-success {
        background-color: #8B0000 !important;
        border-color: #8B0000 !important;
        color: #F5F5F5 !important;
        font-weight: 700 !important;
        border-radius: 8px !important;
        transition: all 0.3s ease !important;
    }

    .btn-success:hover {
        background-color: #8B0000 !important;
        border-color: #8B0000 !important;
        transform: translateY(-2px) !important;
        box-shadow: 0 6px 15px rgba(213, 1, 29, 0.4) !important;
    }

    .form-check-label {
        color: #F5F5F5 !important;
    }

    .text-muted {
        color: #CCCCCC !important;
    }

    .error-message {
        color: #8B0000 !important;
        font-weight: 600 !important;
        font-size: 14px !important;
    }

    h2 {
        color: #F5F5F5 !important;
        font-weight: 700 !important;
    }

    a {
        color: #8B0000 !important;
        text-decoration: none !important;
        transition: color 0.3s ease !important;
    }

    a:hover {
        color: #8B0000 !important;
    }
</style>

<section class="vh-100" style="background-color: #0A0A0A; display: flex; align-items: center; justify-content: center;">
  <div class="container">
    <div class="row d-flex justify-content-center align-items-center">
      <div class="col-12 col-md-9 col-lg-7 col-xl-6">
        <div class="card register-card">
            <div class="card-body p-5">
              <h2 class="text-uppercase text-center mb-5">Create an account</h2>
              <c:if test="${not empty sessionScope.exist_user and sessionScope.exist_user != ''}">
                <div class="text-center mb-3">
                  <span class="error-message">${sessionScope.exist_user}</span>
                </div>
              </c:if>
              <form action="register" method="post">

                <div data-mdb-input-init class="form-outline mb-4">
                  <input type="text" name="name" class="form-control form-control-lg" required="required"/>
                  <label class="form-label" for="form3Example1cg">Your Name</label>
                  <c:if test="${not empty sessionScope.err_name}">
                    <span class="error-message" style="display: block; margin-top: 5px;">${sessionScope.err_name}</span>
                  </c:if>
                </div>
                <div data-mdb-input-init class="form-outline mb-4">
                  <input type="phone" name="phone" class="form-control form-control-lg" required="required"/>
                  <label class="form-label" for="form3Example1cg">Your Phone</label>
                  <c:if test="${not empty sessionScope.err_phone}">
                    <span class="error-message" style="display: block; margin-top: 5px;">${sessionScope.err_phone}</span>
                  </c:if>
                </div>

                <div data-mdb-input-init class="form-outline mb-4">
                  <input type="text" name="email" class="form-control form-control-lg" required="required"/>
                  <label class="form-label" for="form3Example3cg">Your Email</label>
                  <c:if test="${not empty sessionScope.err_email}">
                    <span class="error-message" style="display: block; margin-top: 5px;">${sessionScope.err_email}</span>
                  </c:if>
                </div>

                <div data-mdb-input-init class="form-outline mb-4">
                  <input type="password" name="password" class="form-control form-control-lg" required="required"/>
                  <label class="form-label" for="form3Example4cg">Password</label>
                  <c:if test="${not empty sessionScope.err_password}">
                    <span class="error-message" style="display: block; margin-top: 5px;">${sessionScope.err_password}</span>
                  </c:if>
                </div>

                <div data-mdb-input-init class="form-outline mb-4">
                  <input type="password" name="repassword" class="form-control form-control-lg" required="required"/>
                  <label class="form-label" for="form3Example4cdg">Repeat your password</label>
                  <c:if test="${not empty sessionScope.err_repassword}">
                    <span class="error-message" style="display: block; margin-top: 5px;">${sessionScope.err_repassword}</span>
                  </c:if>
                </div>

                <div class="form-check d-flex justify-content-center mb-5">
                  <input class="form-check-input me-2" type="checkbox" value="" id="form2Example3cg" />
                  <label class="form-check-label" for="form2Example3g">
                    I agree all statements in <a href="#!" class="text-body"><u>Terms of service</u></a>
                  </label>
                </div>

                <div class="d-flex justify-content-center">
                  <button  type="submit" data-mdb-button-init
                    data-mdb-ripple-init class="btn btn-success btn-block btn-lg gradient-custom-4 text-body" href="login">Register</button>
                </div>

                <p class="text-center text-muted mt-5 mb-0" style="color: #CCCCCC !important;">Have already an account? <a href="login"
                    class="fw-bold"><u>Login here</u></a></p>

              </form>

            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>