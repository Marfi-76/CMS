<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.DatabaseConnection" %>
<%
    if (session.getAttribute("userType") == null || !"teacher".equals(session.getAttribute("userType"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    String teacherName = (String) session.getAttribute("name");
    Integer teacherId = (Integer) session.getAttribute("userId");
    
    if (teacherId == null || teacherName == null) {
        session.invalidate();
        response.sendRedirect("login.jsp?error=Session expired. Please login again.");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Teacher Dashboard - CMS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
    <style>
        .student-list-item {
            transition: background-color 0.2s;
        }
        .student-list-item:hover {
            background-color: rgba(0, 0, 0, 0.02);
        }
    </style>
</head>
<body class="theme-teacher">
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg fixed-top glass-navbar px-4">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold d-flex align-items-center" href="#">
                <i class="bi bi-mortarboard-fill text-success me-2"></i> CMS <span class="badge bg-success ms-2">Teacher</span>
            </a>
            <div class="d-flex align-items-center gap-3">
                <div class="d-none d-md-block text-end">
                    <div class="fw-bold"><%= teacherName %></div>
                    <div class="small text-muted">Academic Staff</div>
                </div>
                <div class="dropdown">
                    <a href="#" class="d-flex align-items-center text-decoration-none dropdown-toggle" data-bs-toggle="dropdown">
                        <div class="bg-success text-white rounded-circle d-flex align-items-center justify-content-center" style="width: 40px; height: 40px;">
                            <%= teacherName.substring(0, 1).toUpperCase() %>
                        </div>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end shadow-sm border-0 mt-2">
                        <li><a class="dropdown-item text-danger" href="logout"><i class="bi bi-box-arrow-right me-2"></i>Logout</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container py-5 mt-5">
        <div class="row mb-4 animate-fade-in">
            <div class="col-12">
                <div class="glass-card d-flex justify-content-between align-items-center p-4">
                    <div>
                        <h2 class="fw-bold mb-1">My Course Load</h2>
                        <p class="text-muted mb-0">Manage your assigned courses and student enrollments</p>
                    </div>
                    <div class="d-none d-md-block">
                        <i class="bi bi-easel2 text-success opacity-50 display-4"></i>
                    </div>
                </div>
            </div>
        </div>

        <div class="animate-fade-in" style="animation-delay: 0.1s;">
<%
    try {
        Connection conn = DatabaseConnection.getConnection();
        String sql = "SELECT id, course_code, course_name, description FROM courses WHERE teacher_id = ? ORDER BY created_at DESC";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setInt(1, teacherId);
        ResultSet rs = stmt.executeQuery();
        boolean found = false;
        while (rs.next()) {
            found = true;
            int courseId = rs.getInt("id");
%>
            <div class="glass-card mb-4 p-0 overflow-hidden">
                <div class="p-4 border-bottom bg-light bg-opacity-50">
                    <div class="d-flex justify-content-between align-items-start">
                        <div>
                            <div class="mb-2">
                                <span class="badge bg-success rounded-pill px-3 py-2"><%= rs.getString("course_code") %></span>
                            </div>
                            <h3 class="fw-bold text-dark mb-1"><%= rs.getString("course_name") %></h3>
                            <p class="text-secondary mb-0" style="max-width: 800px;">
                                <%= rs.getString("description") != null ? rs.getString("description") : "No description provided." %>
                            </p>
                        </div>
                        <button class="btn btn-outline-success rounded-pill px-4" type="button" data-bs-toggle="collapse" data-bs-target="#students<%= courseId %>">
                            <i class="bi bi-people me-2"></i>Students
                        </button>
                    </div>
                </div>

                <div class="collapse" id="students<%= courseId %>">
                    <div class="p-4 bg-white">
                        <h5 class="fw-bold mb-3 small text-uppercase text-muted letter-spacing-1">Enrolled Students</h5>
                        <div class="row g-3">
<%
            String studentSql = "SELECT u.name, u.email, r.registration_date FROM registrations r JOIN users u ON r.student_id = u.id WHERE r.course_id = ? ORDER BY r.registration_date";
            PreparedStatement stuStmt = conn.prepareStatement(studentSql);
            stuStmt.setInt(1, courseId);
            ResultSet stuRs = stuStmt.executeQuery();
            boolean hasStudents = false;
            while (stuRs.next()) {
                hasStudents = true;
%>
                            <div class="col-md-6 col-lg-4">
                                <div class="p-3 border rounded-3 student-list-item h-100">
                                    <div class="d-flex align-items-center mb-2">
                                        <div class="bg-primary bg-opacity-10 text-primary rounded-circle d-flex align-items-center justify-content-center me-3" style="width: 40px; height: 40px;">
                                            <%= stuRs.getString("name").substring(0, 1) %>
                                        </div>
                                        <div>
                                            <div class="fw-bold text-dark"><%= stuRs.getString("name") %></div>
                                            <div class="small text-muted text-truncate" style="max-width: 150px;">
                                                <%= stuRs.getString("email") %>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="small text-muted mt-2 pt-2 border-top">
                                        <i class="bi bi-calendar-event me-1"></i> Registered: <%= stuRs.getDate("registration_date") %>
                                    </div>
                                </div>
                            </div>
<%
            }
            if (!hasStudents) {
%>
                            <div class="col-12 text-center py-4 text-muted">
                                <i class="bi bi-person-slash display-4 mb-2 d-block opacity-25"></i>
                                No students have enrolled in this course yet.
                            </div>
<%
            }
            stuRs.close();
            stuStmt.close();
%>
                        </div>
                    </div>
                </div>
            </div>
<%
        }
        if (!found) {
%>
            <div class="glass-card text-center py-5">
                <i class="bi bi-emoji-coffee display-1 text-muted opacity-25 mb-3 d-block"></i>
                <h3 class="fw-bold text-muted">No Courses Assigned</h3>
                <p class="text-secondary">You currently don't have any courses assigned to you.</p>
            </div>
<%
        }
        rs.close();
        stmt.close();
    } catch (Exception e) {
        e.printStackTrace();
%>
        <div class="alert alert-danger shadow-sm border-0 rounded-3">
            <i class="bi bi-exclamation-triangle-fill me-2"></i>
            Error loading courses: <%= e.getMessage() %>
        </div>
<%
    }
%>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
