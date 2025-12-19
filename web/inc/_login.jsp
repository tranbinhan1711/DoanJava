<!--Main Navigation-->
<header>
    <style>
        /* Custom Red Black Theme for Login */
        body {
            background-color: #0A0A0A !important;
            color: #F5F5F5 !important;
        }

        #intro {
            background-color: #0A0A0A !important;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        /* Height for devices larger than 576px */
        @media (min-width: 992px) {
            #intro {
                margin-top: 0;
            }
        }

        .login-form-container {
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

        .btn-primary {
            background-color: #8B0000 !important;
            border-color: #8B0000 !important;
            color: #F5F5F5 !important;
            font-weight: 700 !important;
            border-radius: 8px !important;
            transition: all 0.3s ease !important;
        }

        .btn-primary:hover {
            background-color: #8B0000 !important;
            border-color: #8B0000 !important;
            transform: translateY(-2px) !important;
            box-shadow: 0 6px 15px rgba(213, 1, 29, 0.4) !important;
        }

        .form-check-label {
            color: #F5F5F5 !important;
        }

        .link-danger {
            color: #8B0000 !important;
            font-weight: 600 !important;
        }

        a {
            color: #8B0000 !important;
            text-decoration: none !important;
            transition: color 0.3s ease !important;
        }

        a:hover {
            color: #8B0000 !important;
        }

        .text-muted {
            color: #CCCCCC !important;
        }
    </style>



    <!-- Login Form Container -->
    <div id="intro">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-xl-5 col-md-8">
                    <form class="login-form-container p-5" action="${pageContext.request.contextPath}/login" method="post">
                            <div class="link-danger">${error_login}</div>
                            <!-- Email input -->
                            <div class="form-outline mb-4" data-mdb-input-init>
                                <input type="text" name="emailphone" class="form-control" />
                                <label class="form-label" for="form1Example1">Email address or Phone number</label>
                            </div>

                            <!-- Password input -->
                            <div class="form-outline mb-4" data-mdb-input-init>
                                <input type="password" name="password" class="form-control" />
                                <label class="form-label" for="form1Example2">Password</label>
                            </div>

                            <!-- 2 column grid layout for inline styling -->
                            <div class="row mb-4">
                                <div class="col d-flex justify-content-center">
                                    <!-- Checkbox -->
                                    <div class="form-check">
                                        <input class="form-check-input" type="checkbox" value="" id="form1Example3" checked />
                                        <label class="form-check-label" for="form1Example3">
                                            Remember me
                                        </label>
                                    </div>
                                </div>

                                <div class="col text-center">
                                    <!-- Simple link -->
                                    <a href="#!">Forgot password?</a>
                                </div>
                            </div>

                            <!-- Submit button -->
                            <button type="submit" class="btn btn-primary btn-block">Sign in</button>
                            <div style="color: #F5F5F5; margin-top: 20px;"> Don't have an account? <a href="register" style="color: #8B0000; font-weight: 600;">Register</a></div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Background image --
