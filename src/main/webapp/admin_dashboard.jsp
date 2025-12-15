<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="util.DatabaseConnection" %>
<%
if (session.getAttribute("userType") == null || !"admin".equals(session.getAttribute("userType"))) {
    response.sendRedirect("login.jsp");
    return;
}
String adminName = (String) session.getAttribute("name");
int totalCourses = 0, totalTeachers = 0, totalStudents = 0;
try {
    Connection conn = DatabaseConnection.getConnection();
    Statement stmt = conn.createStatement();
    ResultSet rs = stmt.executeQuery("SELECT COUNT(*) as count FROM courses");
    if (rs.next()) totalCourses = rs.getInt("count");
    rs.close();
    rs = stmt.executeQuery("SELECT COUNT(*) as count FROM users WHERE user_type = 'teacher'");
    if (rs.next()) totalTeachers = rs.getInt("count");
    rs.close();
    rs = stmt.executeQuery("SELECT COUNT(*) as count FROM users WHERE user_type = 'student'");
    if (rs.next()) totalStudents = rs.getInt("count");
    rs.close();
    stmt.close();
} catch (Exception e) {
    e.printStackTrace();
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; padding: 20px; }
        .stat-card { background: white; border-radius: 15px; padding: 25px; margin-bottom: 20px; }
        .table thead { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
    </style>
</head>
<body>
    <div class="container">
        <div class="container">
        <div class="bg-white p-4 rounded mb-4 position-relative">
    <h1><i class="bi bi-person-circle text-info"></i> <%= adminName %></h1>
    <a href="logout" class="btn btn-secondary position-absolute top-0 end-0 m-3 mt-4">
        Logout
    </a>
</div>
        <div class="row">
            <div class="col-md-4"><div class="stat-card"><h3><%= totalCourses %></h3><p>Total Courses</p></div></div>
            <div class="col-md-4"><div class="stat-card"><h3><%= totalTeachers %></h3><p>Total Teachers</p></div></div>
            <div class="col-md-4"><div class="stat-card"><h3><%= totalStudents %></h3><p>Total Students</p></div></div>
        </div>
        <div class="bg-white p-4 rounded">
            <h2>Course Management <a href="add_course.jsp" class="btn btn-primary">Add New Course</a></h2>
            <% if (request.getParameter("success") != null) { %>
                <div class="alert alert-success"><%= request.getParameter("success") %></div>
            <% } %>
            <table class="table table-hover">
                <thead><tr><th>Code</th><th>Name</th><th>Description</th><th>Teacher</th></tr></thead>
                <tbody>
<%
try {
    Connection conn = DatabaseConnection.getConnection();
    String sql = "SELECT c.course_code, c.course_name, c.description, u.name as teacher_name FROM courses c LEFT JOIN users u ON c.teacher_id = u.id ORDER BY c.created_at DESC";
    Statement stmt = conn.createStatement();
    ResultSet rs = stmt.executeQuery(sql);
    while (rs.next()) {
%>
                    <tr>
                        <td><strong><%= rs.getString("course_code") %></strong></td>
                        <td><%= rs.getString("course_name") %></td>
                        <td><%= rs.getString("description") != null ? rs.getString("description") : "N/A" %></td>
                        <td>
                            <% if (rs.getString("teacher_name") != null) { %>
                                <span class="badge bg-primary"><%= rs.getString("teacher_name") %></span>
                            <% } else { %>
                                <span class="badge bg-secondary">Unassigned</span>
                            <% } %>
                        </td>
                    </tr>
<%
    }
    rs.close();
    stmt.close();
} catch (Exception e) {
    e.printStackTrace();
%>
                    <tr><td colspan="4" class="text-danger">Error loading courses</td></tr>
<%
}
%>
                </tbody>
            </table>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
