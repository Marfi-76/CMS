<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Course Management System</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <link href="css/style.css" rel="stylesheet">
        <style>
            .hero-section {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: white;
                padding: 8rem 0 6rem;
                position: relative;
                overflow: hidden;
            }

            .hero-bg-icon {
                position: absolute;
                opacity: 0.1;
                font-size: 20rem;
                top: -50px;
                right: -50px;
                transform: rotate(-15deg);
            }

            .feature-card {
                background: white;
                border-radius: 20px;
                padding: 2.5rem;
                height: 100%;
                transition: all 0.3s ease;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
                border: 1px solid rgba(0, 0, 0, 0.05);
            }

            .feature-card:hover {
                transform: translateY(-10px);
                box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            }

            .icon-circle {
                width: 80px;
                height: 80px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 2rem;
                margin-bottom: 1.5rem;
            }
        </style>
    </head>

    <body>

        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg fixed-top glass-navbar px-4">
            <div class="container">
                <a class="navbar-brand fw-bold d-flex align-items-center" href="#">
                    <i class="bi bi-mortarboard-fill text-primary me-2"></i> CMS
                </a>
                <div class="d-flex align-items-center gap-3">
                    <a href="login.jsp" class="btn btn-outline-primary rounded-pill px-4">Login</a>
                    <a href="signup.jsp" class="btn btn-primary-gradient rounded-pill px-4">Get Started</a>
                </div>
            </div>
        </nav>

        <!-- Hero Section -->
        <header class="hero-section">
            <i class="bi bi-layers hero-bg-icon"></i>
            <div class="container position-relative">
                <div class="row align-items-center">
                    <div class="col-lg-7 animate-fade-in">
                        <span
                            class="badge bg-white bg-opacity-25 border border-white border-opacity-25 rounded-pill px-3 py-2 mb-4">
                            <i class="bi bi-stars me-2"></i>New Generation Learning
                        </span>
                        <h1 class="display-3 fw-bold mb-4">Master Your Learning<br>Journey Today</h1>
                        <p class="lead mb-5 opacity-75" style="max-width: 600px;">Experience a unified platform where
                            students, teachers, and administrators collaborate seamlessly. Manage courses, track
                            progress, and achieve your academic goals.</p>
                        <div class="d-flex gap-3">
                            <a href="signup.jsp"
                                class="btn btn-light rounded-pill px-5 py-3 fw-bold text-primary shadow-lg">
                                Start Learning Free
                            </a>
                            <a href="#features" class="btn btn-outline-light rounded-pill px-5 py-3 fw-bold">
                                Explore Features
                            </a>
                        </div>
                    </div>
                    <div class="col-lg-5 d-none d-lg-block animate-fade-in" style="animation-delay: 0.2s;">
                        <img src="https://img.freepik.com/free-vector/online-learning-concept-illustration_114360-502.jpg?w=800"
                            alt="Learning"
                            class="img-fluid rounded-4 shadow-lg border border-4 border-white border-opacity-25"
                            style="opacity: 0.9;">
                        <!-- Note: Using external placeholder image for demo, in production use local assets -->
                    </div>
                </div>
            </div>
        </header>

        <!-- Features Section -->
        <section id="features" class="py-5 bg-light">
            <div class="container py-5">
                <div class="text-center mb-5">
                    <h5 class="text-primary fw-bold letter-spacing-1">WHY CHOOSE US</h5>
                    <h2 class="display-5 fw-bold">Everything You Need To Excel</h2>
                </div>

                <div class="row g-4">
                    <div class="col-md-4">
                        <div class="feature-card">
                            <div class="icon-circle bg-primary bg-opacity-10 text-primary">
                                <i class="bi bi-people"></i>
                            </div>
                            <h3 class="fw-bold mb-3">For Students</h3>
                            <p class="text-muted">Enroll in courses instantly, track your progress, and access learning
                                materials from anywhere.</p>
                            <ul class="list-unstyled text-muted mt-4 small">
                                <li class="mb-2"><i class="bi bi-check-circle-fill text-success me-2"></i>One-click
                                    enrollment</li>
                                <li class="mb-2"><i class="bi bi-check-circle-fill text-success me-2"></i>Progress
                                    tracking</li>
                                <li><i class="bi bi-check-circle-fill text-success me-2"></i>Mobile friendly</li>
                            </ul>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="feature-card">
                            <div class="icon-circle bg-success bg-opacity-10 text-success">
                                <i class="bi bi-easel"></i>
                            </div>
                            <h3 class="fw-bold mb-3">For Teachers</h3>
                            <p class="text-muted">Manage your classes efficiently. View student lists, organize
                                curriculum, and stay connected.</p>
                            <ul class="list-unstyled text-muted mt-4 small">
                                <li class="mb-2"><i class="bi bi-check-circle-fill text-success me-2"></i>Class roster
                                    view</li>
                                <li class="mb-2"><i class="bi bi-check-circle-fill text-success me-2"></i>Curriculum
                                    management</li>
                                <li><i class="bi bi-check-circle-fill text-success me-2"></i>Easy communication</li>
                            </ul>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="feature-card">
                            <div class="icon-circle bg-info bg-opacity-10 text-info">
                                <i class="bi bi-shield-check"></i>
                            </div>
                            <h3 class="fw-bold mb-3">For Admins</h3>
                            <p class="text-muted">Full control over the system. Manage users, courses, and platform
                                settings with ease.</p>
                            <ul class="list-unstyled text-muted mt-4 small">
                                <li class="mb-2"><i class="bi bi-check-circle-fill text-success me-2"></i>User
                                    management</li>
                                <li class="mb-2"><i class="bi bi-check-circle-fill text-success me-2"></i>Course
                                    creation</li>
                                <li><i class="bi bi-check-circle-fill text-success me-2"></i>System analytics</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Footer -->
        <footer class="bg-white py-5 border-top">
            <div class="container">
                <div class="row align-items-center">
                    <div class="col-md-6 text-center text-md-start mb-3 mb-md-0">
                        <div class="d-flex align-items-center mb-2">
                            <i class="bi bi-mortarboard-fill text-primary me-2 fs-4"></i>
                            <span class="fw-bold fs-4">CMS</span>
                        </div>
                        <p class="text-muted small mb-0">© 2025 Course Management System. All rights reserved.</p>
                    </div>
                    <div class="col-md-6 text-center text-md-end">
                        <div class="d-flex justify-content-center justify-content-md-end gap-3 text-muted">
                            <a href="#" class="text-decoration-none text-muted">Privacy Policy</a>
                            <span>•</span>
                            <a href="#" class="text-decoration-none text-muted">Terms of Service</a>
                            <span>•</span>
                            <a href="#" class="text-decoration-none text-muted">Contact</a>
                        </div>
                    </div>
                </div>
            </div>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>