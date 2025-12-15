<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.DatabaseConnection" %>
<%
    // Security check: Only admins can delete courses
    if (session.getAttribute("userType") == null || !"admin".equals(session.getAttribute("userType"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    String courseIdStr = request.getParameter("id");
    if (courseIdStr != null && !courseIdStr.trim().isEmpty()) {
        try {
            int courseId = Integer.parseInt(courseIdStr);
            Connection conn = DatabaseConnection.getConnection();
            
            // First, delete related registrations (foreign key constraint)
            String deleteRegistrations = "DELETE FROM registrations WHERE course_id = ?";
            PreparedStatement pstmt1 = conn.prepareStatement(deleteRegistrations);
            pstmt1.setInt(1, courseId);
            pstmt1.executeUpdate();
            pstmt1.close();
            
            // Then delete the course
            String deleteCourse = "DELETE FROM courses WHERE id = ?";
            PreparedStatement pstmt2 = conn.prepareStatement(deleteCourse);
            pstmt2.setInt(1, courseId);
            int rowsAffected = pstmt2.executeUpdate();
            pstmt2.close();
            
            if (rowsAffected > 0) {
                response.sendRedirect("admin_dashboard.jsp?success=Course deleted successfully");
            } else {
                response.sendRedirect("admin_dashboard.jsp?error=Course not found");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("admin_dashboard.jsp?error=Invalid course ID");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_dashboard.jsp?error=Error deleting course: " + e.getMessage());
        }
    } else {
        response.sendRedirect("admin_dashboard.jsp");
    }
%>
