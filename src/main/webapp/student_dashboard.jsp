<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.sql.*" %>
        <%@ page import="util.DatabaseConnection" %>
            <%@ page import="java.util.*" %>
                <% if (session.getAttribute("userType")==null || !"student".equals(session.getAttribute("userType"))) {
                    response.sendRedirect("login.jsp"); return; } String studentName=(String)
                    session.getAttribute("name"); Integer studentId=(Integer) session.getAttribute("userId"); if
                    (studentId==null || studentName==null) { session.invalidate();
                    response.sendRedirect("login.jsp?error=Session expired. Please login again."); return; } %>
                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <meta charset="UTF-8">
                        <meta name="viewport" content="width=device-width, initial-scale=1.0">
                        <title>Student Dashboard - CMS</title>
                        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
                            rel="stylesheet">
                        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css"
                            rel="stylesheet">
                        <link
                            href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
                            rel="stylesheet">
                        <link href="css/style.css" rel="stylesheet">
                        <style>
                            .course-grid {
                                display: grid;
                                grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
                                gap: 1.5rem;
                            }
                        </style>
                    </head>

                    <body class="theme-student">
                        <!-- Navbar -->
                        <nav class="navbar navbar-expand-lg fixed-top glass-navbar px-4">
                            <div class="container-fluid">
                                <a class="navbar-brand fw-bold d-flex align-items-center" href="#">
                                    <i class="bi bi-mortarboard-fill text-info me-2"></i> CMS <span
                                        class="badge bg-info ms-2">Student</span>
                                </a>
                                <div class="d-flex align-items-center gap-3">
                                    <div class="d-none d-md-block text-end">
                                        <div class="fw-bold">
                                            <%= studentName %>
                                        </div>
                                        <div class="small text-muted">Learner</div>
                                    </div>
                                    <div class="dropdown">
                                        <a href="#"
                                            class="d-flex align-items-center text-decoration-none dropdown-toggle"
                                            data-bs-toggle="dropdown">
                                            <div class="bg-info text-white rounded-circle d-flex align-items-center justify-content-center"
                                                style="width: 40px; height: 40px;">
                                                <%= studentName.substring(0, 1).toUpperCase() %>
                                            </div>
                                        </a>
                                        <ul class="dropdown-menu dropdown-menu-end shadow-sm border-0 mt-2">
                                            <li><a class="dropdown-item text-danger" href="logout"><i
                                                        class="bi bi-box-arrow-right me-2"></i>Logout</a></li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </nav>

                        <!-- Main Content -->
                        <div class="container py-5 mt-5">

                            <div class="row mb-5 animate-fade-in">
                                <div class="col-12">
                                    <div class="glass-card d-flex justify-content-between align-items-center p-4">
                                        <div>
                                            <h2 class="fw-bold mb-1">My Dashboard</h2>
                                            <p class="text-muted mb-0">Track your progress and enroll in new learning
                                                opportunities</p>
                                        </div>
                                        <div class="d-none d-md-block">
                                            <i class="bi bi-journal-bookmark-fill text-info opacity-50 display-4"></i>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <% if (request.getParameter("success") !=null) { %>
                                <div
                                    class="alert alert-success border-0 shadow-sm rounded-3 d-flex align-items-center mb-4 animate-fade-in">
                                    <i
                                        class="bi bi-check-circle-fill me-2 bg-success text-white rounded-circle p-1"></i>
                                    <%= request.getParameter("success") %>
                                </div>
                                <% } %>
                                    <% if (request.getParameter("error") !=null) { %>
                                        <div
                                            class="alert alert-danger border-0 shadow-sm rounded-3 d-flex align-items-center mb-4 animate-fade-in">
                                            <i class="bi bi-exclamation-circle-fill me-2 fs-5"></i>
                                            <%= request.getParameter("error") %>
                                        </div>
                                        <% } %>

                                            <div class="animate-fade-in" style="animation-delay: 0.1s;">
                                                <div class="d-flex align-items-center mb-4">
                                                    <h3 class="fw-bold text-white mb-0 me-3">My Courses</h3>
                                                    <span
                                                        class="badge bg-white text-primary rounded-pill px-3">Enrolled</span>
                                                </div>

                                                <div class="course-grid mb-5">
                                                    <% try { Connection conn=DatabaseConnection.getConnection(); String
                                                        sql="SELECT c.id, c.course_code, c.course_name, c.description, u.name as teacher_name, r.registration_date FROM registrations r JOIN courses c ON r.course_id = c.id LEFT JOIN users u ON c.teacher_id = u.id WHERE r.student_id = ? ORDER BY r.registration_date DESC"
                                                        ; PreparedStatement stmt=conn.prepareStatement(sql);
                                                        stmt.setInt(1, studentId); ResultSet rs=stmt.executeQuery();
                                                        Set<Integer> registeredIds = new HashSet<>();
                                                            boolean found = false;
                                                            while (rs.next()) {
                                                            found = true;
                                                            registeredIds.add(rs.getInt("id"));
                                                            %>
                                                            <div class="glass-card p-0 h-100 d-flex flex-column">
                                                                <div class="p-4 flex-grow-1">
                                                                    <div class="d-flex justify-content-between mb-3">
                                                                        <span
                                                                            class="badge bg-primary bg-opacity-10 text-primary border border-primary border-opacity-10">
                                                                            <%= rs.getString("course_code") %>
                                                                        </span>
                                                                        <small class="text-muted"><i
                                                                                class="bi bi-calendar-check me-1"></i>
                                                                            <%= rs.getDate("registration_date") %>
                                                                        </small>
                                                                    </div>
                                                                    <h4 class="fw-bold mb-2">
                                                                        <%= rs.getString("course_name") %>
                                                                    </h4>
                                                                    <p class="text-muted small mb-0 line-clamp-3">
                                                                        <%= rs.getString("description") !=null ?
                                                                            rs.getString("description")
                                                                            : "No description provided." %>
                                                                    </p>
                                                                </div>
                                                                <div
                                                                    class="p-3 bg-light bg-opacity-50 border-top mt-auto">
                                                                    <div
                                                                        class="d-flex align-items-center small text-muted">
                                                                        <i class="bi bi-person-circle me-2"></i>
                                                                        Instructor: <span
                                                                            class="fw-semibold ms-1 text-dark">
                                                                            <%= rs.getString("teacher_name") !=null ?
                                                                                rs.getString("teacher_name") : "TBA" %>
                                                                        </span>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <% } if (!found) { %>
                                                                <div class="glass-card text-center py-5 col-span-full"
                                                                    style="grid-column: 1 / -1;">
                                                                    <i
                                                                        class="bi bi-journal-x display-1 text-muted opacity-25 mb-3 d-block"></i>
                                                                    <h4 class="fw-bold text-muted">Not Enrolled Yet</h4>
                                                                    <p class="text-secondary">Browse available courses
                                                                        below to start learning.</p>
                                                                </div>
                                                                <% } rs.close(); stmt.close(); %>
                                                </div>

                                                <div class="d-flex align-items-center mb-4 mt-5">
                                                    <h3 class="fw-bold text-white mb-0 me-3">Available Courses</h3>
                                                    <span
                                                        class="badge bg-white text-info rounded-pill px-3">Catalog</span>
                                                </div>

                                                <div class="course-grid">
                                                    <% sql="SELECT c.id, c.course_code, c.course_name, c.description, u.name as teacher_name FROM courses c LEFT JOIN users u ON c.teacher_id = u.id ORDER BY c.created_at DESC"
                                                        ; Statement allStmt=conn.createStatement(); ResultSet
                                                        allRs=allStmt.executeQuery(sql); boolean hasAvailable=false;
                                                        while (allRs.next()) { int id=allRs.getInt("id"); if
                                                        (registeredIds.contains(id)) continue; hasAvailable=true; %>
                                                        <div class="glass-card p-0 h-100 d-flex flex-column border-0 shadow-sm"
                                                            style="background: rgba(255, 255, 255, 0.9);">
                                                            <div class="p-4 flex-grow-1">
                                                                <div class="mb-3">
                                                                    <span
                                                                        class="badge bg-info bg-opacity-10 text-info border border-info border-opacity-10">
                                                                        <%= allRs.getString("course_code") %>
                                                                    </span>
                                                                </div>
                                                                <h4 class="fw-bold mb-2">
                                                                    <%= allRs.getString("course_name") %>
                                                                </h4>
                                                                <p class="text-muted small mb-0 line-clamp-3">
                                                                    <%= allRs.getString("description") !=null ?
                                                                        allRs.getString("description")
                                                                        : "No description available." %>
                                                                </p>
                                                            </div>
                                                            <div class="p-4 pt-0 mt-auto">
                                                                <div
                                                                    class="d-flex align-items-center justify-content-between mb-3 text-muted small">
                                                                    <span><i class="bi bi-person-badge me-1"></i>
                                                                        <%= allRs.getString("teacher_name") !=null ?
                                                                            allRs.getString("teacher_name") : "TBA" %>
                                                                    </span>
                                                                </div>
                                                                <form action="register-course" method="post">
                                                                    <input type="hidden" name="courseId"
                                                                        value="<%= id %>">
                                                                    <button type="submit"
                                                                        class="btn btn-primary-gradient w-100 btn-sm py-2">
                                                                        <i class="bi bi-plus-lg me-1"></i> Enroll Now
                                                                    </button>
                                                                </form>
                                                            </div>
                                                        </div>
                                                        <% } if (!hasAvailable) { %>
                                                            <div class="glass-card text-center py-5 col-span-full"
                                                                style="grid-column: 1 / -1;">
                                                                <i
                                                                    class="bi bi-check2-circle display-1 text-success opacity-50 mb-3 d-block"></i>
                                                                <h4 class="fw-bold text-success">All Caught Up!</h4>
                                                                <p class="text-secondary">You have registered for all
                                                                    available courses.</p>
                                                            </div>
                                                            <% } allRs.close(); allStmt.close(); } catch (Exception e) {
                                                                e.printStackTrace(); %>
                                                                <div class="alert alert-danger w-100">Error loading
                                                                    courses: <%= e.getMessage() %>
                                                                </div>
                                                                <% } %>
                                                </div>
                                            </div>
                        </div>
                        <script
                            src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
                    </body>

                    </html>