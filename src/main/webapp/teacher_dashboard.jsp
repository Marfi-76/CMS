<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
<html>
<head>
    <title>Teacher Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%); min-height: 100vh; padding: 20px; }
        .course-card { background: white; border-radius: 15px; padding: 25px; margin-bottom: 20px; }
    </style>
</head>
<body>
    <div class="container">
        <div class="container">
        <div class="bg-white p-4 rounded mb-4 position-relative">
    <h1><i class="bi bi-person-circle text-info"></i> <%= teacherName %></h1>
    <a href="logout" class="btn btn-secondary position-absolute top-0 end-0 m-3 mt-4">
        Logout
    </a>
</div>
        <h2 class="text-white">My Courses</h2>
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
        <div class="course-card">
            <h4><span class="badge bg-success"><%= rs.getString("course_code") %></span> <%= rs.getString("course_name") %></h4>
            <p><%= rs.getString("description") != null ? rs.getString("description") : "" %></p>
            <button class="btn btn-sm btn-success" type="button" data-bs-toggle="collapse" data-bs-target="#students<%= courseId %>">View Enrolled Students</button>
            <div class="collapse mt-3" id="students<%= courseId %>">
<%
        String studentSql = "SELECT u.name, u.email, r.registration_date FROM registrations r JOIN users u ON r.student_id = u.id WHERE r.course_id = ? ORDER BY r.registration_date";
        PreparedStatement stuStmt = conn.prepareStatement(studentSql);
        stuStmt.setInt(1, courseId);
        ResultSet stuRs = stuStmt.executeQuery();
        boolean hasStudents = false;
        while (stuRs.next()) {
            hasStudents = true;
%>
                <div class="border-bottom py-2">
                    <strong><%= stuRs.getString("name") %></strong><br>
                    <small><i class="bi bi-envelope"></i> <%= stuRs.getString("email") %> | <i class="bi bi-calendar"></i> <%= stuRs.getDate("registration_date") %></small>
                </div>
<%
        }
        if (!hasStudents) {
%>
                <p class="text-muted">No students enrolled yet.</p>
<%
        }
        stuRs.close();
        stuStmt.close();
%>
            </div>
        </div>
<%
    }
    if (!found) {
%>
        <div class="course-card text-center">
            <p>You don't have any courses assigned yet. Contact your administrator.</p>
        </div>
<%
    }
    rs.close();
    stmt.close();
} catch (Exception e) {
    e.printStackTrace();
%>
        <div class="alert alert-danger">Error loading courses: <%= e.getMessage() %></div>
<%
}
%>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
