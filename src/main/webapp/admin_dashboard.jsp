<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.DatabaseConnection" %>
<%
    if (session.getAttribute("userType") == null || !"admin".equals(session.getAttribute("userType"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    String adminName = (String) session.getAttribute("name");
    
    int totalCourses = 0;
    int totalTeachers = 0;
    int totalStudents = 0;
    
    try {
        Connection conn = DatabaseConnection.getConnection();
        Statement stmt = conn.createStatement();
        
        ResultSet rs = stmt.executeQuery("SELECT COUNT(*) as count FROM courses");
        if (rs.next()) {
            totalCourses = rs.getInt("count");
        }
        rs.close();
        
        rs = stmt.executeQuery("SELECT COUNT(*) as count FROM users WHERE user_type='teacher'");
        if (rs.next()) {
            totalTeachers = rs.getInt("count");
        }
        rs.close();
        
        rs = stmt.executeQuery("SELECT COUNT(*) as count FROM users WHERE user_type='student'");
        if (rs.next()) {
            totalStudents = rs.getInt("count");
        }
        rs.close();
        stmt.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - CMS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
</head>
<body class="theme-admin">
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg fixed-top glass-navbar px-4">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold d-flex align-items-center" href="#">
                <i class="bi bi-mortarboard-fill text-primary me-2"></i> CMS <span class="badge bg-primary ms-2">Admin</span>
            </a>
            <div class="d-flex align-items-center gap-3">
                <div class="d-none d-md-block text-end">
                    <div class="fw-bold"><%= adminName %></div>
                    <div class="small text-muted">Administrator</div>
                </div>
                <div class="dropdown">
                    <a href="#" class="d-flex align-items-center text-decoration-none dropdown-toggle" data-bs-toggle="dropdown">
                        <div class="bg-primary text-white rounded-circle d-flex align-items-center justify-content-center" style="width: 40px; height: 40px;">
                            <%= adminName != null ? adminName.substring(0, 1).toUpperCase() : "A" %>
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
        <div class="row g-4 mb-5 animate-fade-in">
            <div class="col-md-4">
                <div class="glass-card h-100 position-relative overflow-hidden">
                    <i class="bi bi-journal-text position-absolute opacity-25" style="font-size: 8rem; right: -20px; bottom: -20px; color: #667eea;"></i>
                    <h5 class="text-muted fw-bold mb-3">Total Courses</h5>
                    <h2 class="display-4 fw-bold mb-0"><%= totalCourses %></h2>
                    <a href="add_course.jsp" class="btn btn-sm btn-primary-gradient mt-3 stretched-link">
                        <i class="bi bi-plus-lg me-1"></i> Add New
                    </a>
                </div>
            </div>
            <div class="col-md-4">
                <div class="glass-card h-100 position-relative overflow-hidden">
                    <i class="bi bi-person-workspace position-absolute opacity-25" style="font-size: 8rem; right: -20px; bottom: -20px; color: #764ba2;"></i>
                    <h5 class="text-muted fw-bold mb-3">Total Teachers</h5>
                    <h2 class="display-4 fw-bold mb-0"><%= totalTeachers %></h2>
                    <div class="badge bg-success bg-opacity-10 text-success mt-2">Active Staff</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="glass-card h-100 position-relative overflow-hidden">
                    <i class="bi bi-people position-absolute opacity-25" style="font-size: 8rem; right: -20px; bottom: -20px; color: #667eea;"></i>
                    <h5 class="text-muted fw-bold mb-3">Total Students</h5>
                    <h2 class="display-4 fw-bold mb-0"><%= totalStudents %></h2>
                    <div class="badge bg-info bg-opacity-10 text-info mt-2">Enrolled Learners</div>
                </div>
            </div>
        </div>

        <div class="glass-card animate-fade-in" style="animation-delay: 0.1s;">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h3 class="fw-bold mb-1">Course Management</h3>
                    <p class="text-muted mb-0">Overview of all active courses</p>
                </div>
                <a href="add_course.jsp" class="btn btn-primary-gradient">
                    <i class="bi bi-plus-circle me-2"></i>Add Course
                </a>
            </div>

            <% if (request.getParameter("success") != null) { %>
                <div class="alert alert-success border-0 shadow-sm rounded-3 d-flex align-items-center mb-4">
                    <i class="bi bi-check-circle-fill me-2 bg-success text-white rounded-circle p-1"></i>
                    <%= request.getParameter("success") %>
                </div>
            <% } %>
            <% if (request.getParameter("error") != null) { %>
                <div class="alert alert-danger border-0 shadow-sm rounded-3 d-flex align-items-center mb-4">
                    <i class="bi bi-exclamation-circle-fill me-2 bg-danger text-white rounded-circle p-1"></i>
                    <%= request.getParameter("error") %>
                </div>
            <% } %>

            <div class="table-responsive">
                <table class="table table-custom table-hover align-middle mb-0">
                    <thead>
                        <tr>
                            <th class="ps-4">Code</th>
                            <th>Course Name</th>
                            <th>Description</th>
                            <th>Assigned Teacher</th>
                            <th>Status</th>
                            <th class="text-end pe-4">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
<% 
    try {
        Connection conn = DatabaseConnection.getConnection();
        String sql = "SELECT c.id, c.course_code, c.course_name, c.description, u.name as teacher_name FROM courses c LEFT JOIN users u ON c.teacher_id = u.id ORDER BY c.created_at DESC";
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery(sql);
        while (rs.next()) {
%>
                        <tr>
                            <td class="ps-4 fw-bold text-primary"><%= rs.getString("course_code") %></td>
                            <td class="fw-medium"><%= rs.getString("course_name") %></td>
                            <td class="text-muted small text-truncate" style="max-width: 250px;">
                                <%= rs.getString("description") != null ? rs.getString("description") : "N/A" %>
                            </td>
                            <td>
                                <% if (rs.getString("teacher_name") != null) { %>
                                    <div class="d-flex align-items-center">
                                        <div class="bg-primary bg-opacity-10 text-primary rounded-circle d-flex align-items-center justify-content-center me-2" style="width: 32px; height: 32px; font-size: 0.8rem;">
                                            <%= rs.getString("teacher_name").substring(0, 1) %>
                                        </div>
                                        <span><%= rs.getString("teacher_name") %></span>
                                    </div>
                                <% } else { %>
                                    <span class="badge bg-secondary bg-opacity-10 text-secondary border border-secondary border-opacity-25">Unassigned</span>
                                <% } %>
                            </td>
                            <td>
                                <span class="badge bg-success bg-opacity-75 rounded-pill">Active</span>
                            </td>
                            <td class="text-end pe-4">
                                <a href="delete_course.jsp?id=<%= rs.getInt("id") %>" class="btn btn-sm btn-outline-danger" onclick="return confirm('Are you sure you want to delete this course? This will also remove all student registrations for this course.');">
                                    <i class="bi bi-trash"></i>
                                </a>
                            </td>
                        </tr>
<% 
        }
        rs.close();
        stmt.close();
    } catch (Exception e) {
        e.printStackTrace();
%>
                        <tr>
                            <td colspan="6" class="text-center text-danger py-4">Error loading data: <%= e.getMessage() %></td>
                        </tr>
<% 
    } 
%>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
