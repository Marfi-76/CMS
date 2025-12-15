package servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import util.DatabaseConnection;

/**
 * Servlet for student course registration
 * Allows students to enroll in available courses
 */
public class RegisterCourseServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check if user is logged in as student
        HttpSession session = request.getSession(false);
        if (session == null || !"student".equals(session.getAttribute("userType"))) {
            response.sendRedirect("login.jsp");
            return;
        }

        Integer studentId = (Integer) session.getAttribute("userId");
        String courseIdStr = request.getParameter("courseId");

        if (courseIdStr == null || courseIdStr.trim().isEmpty()) {
            response.sendRedirect("student_dashboard.jsp?error=Invalid course");
            return;
        }

        try {
            Connection conn = DatabaseConnection.getConnection();
            int courseId = Integer.parseInt(courseIdStr);

            // Insert registration
            String sql = "INSERT INTO registrations (student_id, course_id) VALUES (?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, studentId);
            stmt.setInt(2, courseId);

            int rowsInserted = stmt.executeUpdate();
            stmt.close();

            if (rowsInserted > 0) {
                response.sendRedirect("student_dashboard.jsp?success=Course registered successfully");
            } else {
                response.sendRedirect("student_dashboard.jsp?error=Failed to register for course");
            }

        } catch (Exception e) {
            e.printStackTrace();
            String errorMsg = "Registration failed";
            if (e.getMessage().contains("Duplicate entry")) {
                errorMsg = "You are already registered for this course";
            }
            response.sendRedirect("student_dashboard.jsp?error=" + errorMsg);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
