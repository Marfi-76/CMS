<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Sign Up - Course Management System</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <link href="css/style.css" rel="stylesheet">
        <style>
            .split-bg-right {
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
            <!-- Left Side: Signup Form -->
            <div class="col-lg-5 col-12 bg-white d-flex align-items-center justify-content-center p-5">
                <div class="w-100 animate-fade-in" style="max-width: 450px; animation-delay: 0.2s;">
                    <div class="text-center mb-4 d-lg-none">
                        <i class="bi bi-mortarboard-fill text-primary display-4"></i>
                        <h2 class="fw-bold mt-2">CMS</h2>
                    </div>

                    <h3 class="fw-bold mb-1">Create Account</h3>
                    <p class="text-muted mb-4">Join our learning community today.</p>

                    <% if (request.getParameter("error") !=null) { %>
                        <div class="alert alert-danger border-0 shadow-sm rounded-3 d-flex align-items-center mb-4">
                            <i class="bi bi-exclamation-circle-fill me-2 fs-5"></i>
                            <%= request.getParameter("error") %>
                        </div>
                        <% } %>

                            <form action="signup" method="post">
                                <div class="mb-3">
                                    <label class="form-label text-muted small fw-bold">FULL NAME</label>
                                    <div class="input-group">
                                        <span class="input-group-text border-end-0 bg-light rounded-start-3 ms-1 ps-3">
                                            <i class="bi bi-person-video text-primary"></i>
                                        </span>
                                        <input type="text" class="form-control border-start-0 bg-light ps-2" name="name"
                                            placeholder="John Doe" required style="border-left: none;">
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label text-muted small fw-bold">EMAIL ADDRESS</label>
                                    <div class="input-group">
                                        <span class="input-group-text border-end-0 bg-light rounded-start-3 ms-1 ps-3">
                                            <i class="bi bi-envelope text-primary"></i>
                                        </span>
                                        <input type="email" class="form-control border-start-0 bg-light ps-2"
                                            name="email" placeholder="john@example.com" required
                                            style="border-left: none;">
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label text-muted small fw-bold">USERNAME</label>
                                    <div class="input-group">
                                        <span class="input-group-text border-end-0 bg-light rounded-start-3 ms-1 ps-3">
                                            <i class="bi bi-person text-primary"></i>
                                        </span>
                                        <input type="text" class="form-control border-start-0 bg-light ps-2"
                                            name="username" placeholder="johndoe" required style="border-left: none;">
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label text-muted small fw-bold">PASSWORD</label>
                                    <div class="input-group">
                                        <span class="input-group-text border-end-0 bg-light rounded-start-3 ms-1 ps-3">
                                            <i class="bi bi-lock text-primary"></i>
                                        </span>
                                        <input type="password" class="form-control border-start-0 bg-light ps-2"
                                            name="password" placeholder="Min. 8 characters" required
                                            style="border-left: none;">
                                    </div>
                                </div>

                                <div class="mb-4">
                                    <label class="form-label text-muted small fw-bold">I AM A</label>
                                    <div class="row g-2">
                                        <div class="col-6">
                                            <input type="radio" class="btn-check" name="userType" id="student"
                                                value="student" checked>
                                            <label class="btn btn-outline-primary w-100 py-2" for="student">
                                                <i class="bi bi-backpack2-fill d-block mb-1"></i> Student
                                            </label>
                                        </div>
                                        <div class="col-6">
                                            <input type="radio" class="btn-check" name="userType" id="teacher"
                                                value="teacher">
                                            <label class="btn btn-outline-primary w-100 py-2" for="teacher">
                                                <i class="bi bi-person-workspace d-block mb-1"></i> Teacher
                                            </label>
                                        </div>
                                    </div>
                                </div>

                                <button type="submit" class="btn btn-primary-gradient w-100 py-3 mb-4 shadow-sm">
                                    Create Account <i class="bi bi-arrow-right ms-2"></i>
                                </button>

                                <div class="text-center">
                                    <span class="text-muted">Already have an account?</span>
                                    <a href="login.jsp" class="text-decoration-none fw-bold ms-1"
                                        style="color: #667eea;">Sign in</a>
                                </div>
                            </form>
                </div>
            </div>

            <!-- Right Side: Hero Area -->
            <div class="col-lg-7 d-none d-lg-flex split-bg-right flex-column text-center">
                <div class="animate-fade-in">
                    <i class="bi bi-rocket-takeoff-fill display-1 mb-4 d-block" style="opacity: 0.9;"></i>
                    <h1 class="hero-title">Start Your<br>Adventure</h1>
                    <p class="lead mb-4" style="opacity: 0.9;">Join thousands of students and teachers transforming
                        education together.</p>
                    <div class="row justify-content-center g-4 mt-2">
                        <div class="col-auto">
                            <div class="d-flex align-items-center text-white">
                                <i class="bi bi-check-circle-fill h4 me-2 mb-0" style="color: #2af598;"></i>
                                <span class="h5 mb-0">Free Access</span>
                            </div>
                        </div>
                        <div class="col-auto">
                            <div class="d-flex align-items-center text-white">
                                <i class="bi bi-check-circle-fill h4 me-2 mb-0" style="color: #2af598;"></i>
                                <span class="h5 mb-0">Instant Setup</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </body>

    </html>