<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="util.DatabaseConnection" %>
<%
if (session.getAttribute("userType") == null || !"admin".equals(session.getAttribute("userType"))) {
    response.sendRedirect("login.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Course</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 40px 20px; }
    </style>
</head>
<body>
    <div class="card" style="max-width: 600px; width: 100%;">
        <div class="card-header bg-primary text-white text-center">
            <h2>Add New Course</h2>
        </div>
        <div class="card-body">
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-danger"><%= request.getAttribute("error") %></div>
            <% } %>
            <form action="add-course" method="post">
                <div class="mb-3">
                    <label class="form-label">Course Code *</label>
                    <input type="text" class="form-control" name="courseCode" placeholder="e.g., CS101" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Course Name *</label>
                    <input type="text" class="form-control" name="courseName" placeholder="e.g., Introduction to Programming" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Description</label>
                    <textarea class="form-control" name="description" rows="3"></textarea>
                </div>
                <div class="mb-3">
                    <label class="form-label">Assign Teacher</label>
                    <select class="form-select" name="teacherId">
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
                <div class="d-flex justify-content-between">
                    <a href="admin_dashboard.jsp" class="btn btn-secondary">Back</a>
                    <button type="submit" class="btn btn-primary">Create Course</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
