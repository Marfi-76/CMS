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
 * Servlet for adding new courses
 * Admin-only functionality for course creation and teacher assignment
 */
public class AddCourseServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check if user is logged in as admin
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("userType"))) {
            response.sendRedirect("login.jsp");
            return;
        }

        String courseName = request.getParameter("courseName");
        String courseCode = request.getParameter("courseCode");
        String description = request.getParameter("description");
        String teacherId = request.getParameter("teacherId");

        // Validate input
        if (courseName == null || courseCode == null || courseName.trim().isEmpty() || courseCode.trim().isEmpty()) {
            request.setAttribute("error", "Course name and code are required");
            request.getRequestDispatcher("add_course.jsp").forward(request, response);
            return;
        }

        try {
            Connection conn = DatabaseConnection.getConnection();

            // Insert new course
            String sql = "INSERT INTO courses (course_name, course_code, description, teacher_id) VALUES (?, ?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, courseName);
            stmt.setString(2, courseCode);
            stmt.setString(3, description);

            if (teacherId != null && !teacherId.trim().isEmpty()) {
                stmt.setInt(4, Integer.parseInt(teacherId));
            } else {
                stmt.setNull(4, java.sql.Types.INTEGER);
            }

            int rowsInserted = stmt.executeUpdate();
            stmt.close();

            if (rowsInserted > 0) {
                response.sendRedirect("admin_dashboard.jsp?success=Course added successfully");
            } else {
                request.setAttribute("error", "Failed to add course. Please try again.");
                request.getRequestDispatcher("add_course.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            String errorMsg = "Error adding course: ";
            if (e.getMessage().contains("Duplicate entry")) {
                errorMsg += "Course code already exists";
            } else {
                errorMsg += e.getMessage();
            }
            request.setAttribute("error", errorMsg);
            request.getRequestDispatcher("add_course.jsp").forward(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("add_course.jsp");
    }
}
