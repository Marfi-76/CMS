<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Login - Course Management System</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <link href="css/style.css" rel="stylesheet">
        <style>
            .split-bg-left {
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(10px);
                display: flex;
                align-items: center;
                justify-content: center;
                color: white;
                padding: 3rem;
            }

            .hero-title {
                font-size: 3.5rem;
                font-weight: 800;
                line-height: 1.2;
                margin-bottom: 1.5rem;
            }
        </style>
    </head>

    <body>
        <div class="container-fluid min-vh-100 p-0 d-flex align-items-stretch">
            <!-- Left Side: Hero Area -->
            <div class="col-lg-7 d-none d-lg-flex split-bg-left flex-column text-center">
                <div class="animate-fade-in">
                    <i class="bi bi-mortarboard-fill display-1 mb-4 d-block" style="opacity: 0.9;"></i>
                    <h1 class="hero-title">Elevate Your<br>Learning Journey</h1>
                    <p class="lead mb-4" style="opacity: 0.9;">Seamlessly manage courses, track progress, and connect
                        with your academic community.</p>
                    <div class="d-flex justify-content-center gap-3">
                        <div class="px-4 py-3 rounded-4" style="background: rgba(255,255,255,0.1);">
                            <i class="bi bi-people-fill h3 d-block mb-1"></i>
                            <span>Unified</span>
                        </div>
                        <div class="px-4 py-3 rounded-4" style="background: rgba(255,255,255,0.1);">
                            <i class="bi bi-lightning-fill h3 d-block mb-1"></i>
                            <span>Fast</span>
                        </div>
                        <div class="px-4 py-3 rounded-4" style="background: rgba(255,255,255,0.1);">
                            <i class="bi bi-shield-check h3 d-block mb-1"></i>
                            <span>Secure</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Side: Login Form -->
            <div class="col-lg-5 col-12 bg-white d-flex align-items-center justify-content-center p-5">
                <div class="w-100 animate-fade-in" style="max-width: 400px; animation-delay: 0.2s;">
                    <div class="text-center mb-5 d-lg-none">
                        <i class="bi bi-mortarboard-fill text-primary display-4"></i>
                        <h2 class="fw-bold mt-2">CMS</h2>
                    </div>

                    <h3 class="fw-bold mb-1">Welcome back</h3>
                    <p class="text-muted mb-4">Please enter your details to sign in.</p>

                    <% if (request.getParameter("error") !=null) { %>
                        <div class="alert alert-danger border-0 shadow-sm rounded-3 d-flex align-items-center mb-4">
                            <i class="bi bi-exclamation-circle-fill me-2 fs-5"></i>
                            <%= request.getParameter("error") %>
                        </div>
                        <% } %>

                            <% if (request.getParameter("success") !=null) { %>
                                <div
                                    class="alert alert-success border-0 shadow-sm rounded-3 d-flex align-items-center mb-4">
                                    <i class="bi bi-check-circle-fill me-2 fs-5"></i>
                                    <%= request.getParameter("success") %>
                                </div>
                                <% } %>

                                    <form action="login" method="post">
                                        <div class="mb-4">
                                            <label class="form-label text-muted small fw-bold">USERNAME</label>
                                            <div class="input-group">
                                                <span
                                                    class="input-group-text border-end-0 bg-light rounded-start-3 ms-1 ps-3">
                                                    <i class="bi bi-person text-primary"></i>
                                                </span>
                                                <input type="text" class="form-control border-start-0 bg-light ps-2"
                                                    name="username" placeholder="Enter your username" required autofocus
                                                    style="border-left: none;">
                                            </div>
                                        </div>

                                        <div class="mb-5">
                                            <label class="form-label text-muted small fw-bold">PASSWORD</label>
                                            <div class="input-group">
                                                <span
                                                    class="input-group-text border-end-0 bg-light rounded-start-3 ms-1 ps-3">
                                                    <i class="bi bi-lock text-primary"></i>
                                                </span>
                                                <input type="password" class="form-control border-start-0 bg-light ps-2"
                                                    name="password" placeholder="••••••••" required
                                                    style="border-left: none;">
                                            </div>
                                        </div>

                                        <button type="submit"
                                            class="btn btn-primary-gradient w-100 py-3 mb-4 shadow-sm">
                                            Sign In <i class="bi bi-arrow-right ms-2"></i>
                                        </button>

                                        <div class="text-center">
                                            <span class="text-muted">Don't have an account?</span>
                                            <a href="signup.jsp" class="text-decoration-none fw-bold ms-1"
                                                style="color: #667eea;">Create free account</a>
                                        </div>
                                    </form>
                </div>
            </div>
        </div>
    </body>

    </html>