<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.DatabaseConnection" %>
<% 
    if (session.getAttribute("userType") == null || !"admin".equals(session.getAttribute("userType"))) {
        response.sendRedirect("login.jsp"); 
        return; 
    } 
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Course - CMS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
</head>

<body class="theme-admin d-flex align-items-center justify-content-center p-4">

    <div class="glass-card animate-fade-in w-100" style="max-width: 600px;">
        <div class="text-center mb-4">
            <div class="d-inline-flex align-items-center justify-content-center bg-primary bg-opacity-10 text-primary rounded-circle mb-3" style="width: 60px; height: 60px;">
                <i class="bi bi-journal-plus h2 mb-0"></i>
            </div>
            <h2 class="fw-bold mb-1">Add New Course</h2>
            <p class="text-muted">Create a new course and assign a teacher</p>
        </div>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger border-0 shadow-sm rounded-3 d-flex align-items-center mb-4">
                <i class="bi bi-exclamation-circle-fill me-2 fs-5"></i>
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <form action="add-course" method="post">
            <div class="row g-3">
                <div class="col-md-4">
                    <label class="form-label fw-bold text-muted small">CODE</label>
                    <input type="text" class="form-control" name="courseCode" placeholder="CS101" required>
                </div>
                <div class="col-md-8">
                    <label class="form-label fw-bold text-muted small">COURSE NAME</label>
                    <input type="text" class="form-control" name="courseName" placeholder="Introduction to Programming" required>
                </div>

                <div class="col-12">
                    <label class="form-label fw-bold text-muted small">DESCRIPTION</label>
                    <textarea class="form-control" name="description" rows="4" placeholder="Brief overview of the course curriculum..."></textarea>
                </div>

                <div class="col-12">
                    <label class="form-label fw-bold text-muted small">ASSIGN TEACHER</label>
                    <div class="input-group">
                        <span class="input-group-text bg-light border-end-0">
                            <i class="bi bi-person-badge text-primary"></i>
                        </span>
                        <select class="form-select border-start-0 ps-2" name="teacherId">
                            <option value="">Select a teacher (optional)</option>
<% 
    try { 
        Connection conn = DatabaseConnection.getConnection();
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT id, name FROM users WHERE user_type='teacher' ORDER BY name"); 
        while (rs.next()) { 
%>
                            <option value="<%= rs.getInt("id") %>"><%= rs.getString("name") %></option>
<% 
        } 
        rs.close(); 
        stmt.close(); 
    } catch (Exception e) {
        e.printStackTrace(); 
    } 
%>
                        </select>
                    </div>
                </div>

                <div class="col-12 mt-4 d-flex justify-content-between">
                    <a href="admin_dashboard.jsp" class="btn btn-outline-secondary px-4">
                        <i class="bi bi-arrow-left me-2"></i>Back
                    </a>
                    <button type="submit" class="btn btn-primary-gradient px-5">
                        Create Course
                    </button>
                </div>
            </div>
        </form>
    </div>

</body>
</html>
