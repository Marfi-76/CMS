<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="util.DatabaseConnection" %>
<%@ page import="java.util.*" %>
<%
if (session.getAttribute("userType") == null || !"student".equals(session.getAttribute("userType"))) {
    response.sendRedirect("login.jsp");
    return;
}
String studentName = (String) session.getAttribute("name");
Integer studentId = (Integer) session.getAttribute("userId");
if (studentId == null || studentName == null) {
    session.invalidate();
    response.sendRedirect("login.jsp?error=Session expired. Please login again.");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%); min-height: 100vh; padding: 20px; }
        .course-card { background: white; border-radius: 15px; padding: 20px; margin-bottom: 15px; }
    </style>
</head>
<body>
    <div class="container">
        <div class="bg-white p-4 rounded mb-4 position-relative">
    <h1><i class="bi bi-person-circle text-info"></i> <%= studentName %></h1>
    <a href="logout" class="btn btn-secondary position-absolute top-0 end-0 m-3 mt-4">
        Logout
    </a>
</div>
        <% if (request.getParameter("success") != null) { %>
            <div class="alert alert-success"><%= request.getParameter("success") %></div>
        <% } %>
        <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-danger"><%= request.getParameter("error") %></div>
        <% } %>
        <h2 class="text-white">My Registered Courses</h2>
<%
try {
    Connection conn = DatabaseConnection.getConnection();
    String sql = "SELECT c.id, c.course_code, c.course_name, c.description, u.name as teacher_name, r.registration_date FROM registrations r JOIN courses c ON r.course_id = c.id LEFT JOIN users u ON c.teacher_id = u.id WHERE r.student_id = ? ORDER BY r.registration_date DESC";
    PreparedStatement stmt = conn.prepareStatement(sql);
    stmt.setInt(1, studentId);
    ResultSet rs = stmt.executeQuery();
    Set<Integer> registeredIds = new HashSet<>();
    boolean found = false;
    while (rs.next()) {
        found = true;
        registeredIds.add(rs.getInt("id"));
%>
        <div class="course-card">
            <h4><span class="badge bg-primary"><%= rs.getString("course_code") %></span> <%= rs.getString("course_name") %></h4>
            <p><%= rs.getString("description") != null ? rs.getString("description") : "" %></p>
            <small>Teacher: <%= rs.getString("teacher_name") != null ? rs.getString("teacher_name") : "TBA" %> | Registered: <%= rs.getDate("registration_date") %></small>
        </div>
<%
    }
    if (!found) {
%>
        <div class="course-card text-center">
            <p>You haven't registered for any courses yet.</p>
        </div>
<%
    }
    rs.close();
    stmt.close();
%>
        <h2 class="text-white mt-4">Available Courses</h2>
<%
    sql = "SELECT c.id, c.course_code, c.course_name, c.description, u.name as teacher_name FROM courses c LEFT JOIN users u ON c.teacher_id = u.id ORDER BY c.created_at DESC";
    Statement allStmt = conn.createStatement();
    ResultSet allRs = allStmt.executeQuery(sql);
    boolean hasAvailable = false;
    while (allRs.next()) {
        int id = allRs.getInt("id");
        if (registeredIds.contains(id)) continue;
        hasAvailable = true;
%>
        <div class="course-card">
            <div class="d-flex justify-content-between align-items-start">
                <div>
                    <h4><span class="badge bg-info"><%= allRs.getString("course_code") %></span> <%= allRs.getString("course_name") %></h4>
                    <p><%= allRs.getString("description") != null ? allRs.getString("description") : "" %></p>
                    <small>Teacher: <%= allRs.getString("teacher_name") != null ? allRs.getString("teacher_name") : "TBA" %></small>
                </div>
                <form action="register-course" method="post">
                    <input type="hidden" name="courseId" value="<%= id %>">
                    <button type="submit" class="btn btn-success">Register</button>
                </form>
             </div>
        </div>
<%
    }
    if (!hasAvailable) {
%>
        <div class="course-card text-center">
            <p>You are registered for all available courses!</p>
        </div>
<%
    }
    allRs.close();
    allStmt.close();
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
