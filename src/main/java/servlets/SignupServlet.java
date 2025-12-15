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
 * Servlet for user registration
 * Creates new user accounts in the system
 */
public class SignupServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String userType = request.getParameter("userType");

        // Validate input
        if (name == null || email == null || username == null || password == null || userType == null ||
                name.trim().isEmpty() || email.trim().isEmpty() || username.trim().isEmpty() ||
                password.trim().isEmpty() || userType.trim().isEmpty()) {
            request.setAttribute("error", "All fields are required");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }

        try {
            Connection conn = DatabaseConnection.getConnection();

            // Insert new user
            String sql = "INSERT INTO users (name, email, username, password, user_type) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, name);
            stmt.setString(2, email);
            stmt.setString(3, username);
            stmt.setString(4, password);
            stmt.setString(5, userType);

            int rowsInserted = stmt.executeUpdate();
            stmt.close();

            if (rowsInserted > 0) {
                // Registration successful - auto-login
                HttpSession session = request.getSession();
                session.setAttribute("username", username);
                session.setAttribute("name", name);
                session.setAttribute("userType", userType);

                // Redirect to appropriate dashboard
                switch (userType) {
                    case "admin":
                        response.sendRedirect("admin_dashboard.jsp");
                        break;
                    case "teacher":
                        response.sendRedirect("teacher_dashboard.jsp");
                        break;
                    case "student":
                        response.sendRedirect("student_dashboard.jsp");
                        break;
                    default:
                        response.sendRedirect("login.jsp");
                }
            } else {
                request.setAttribute("error", "Registration failed. Please try again.");
                request.getRequestDispatcher("signup.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            String errorMsg = "Registration failed: ";
            if (e.getMessage().contains("Duplicate entry")) {
                errorMsg += "Username or email already exists";
            } else {
                errorMsg += e.getMessage();
            }
            request.setAttribute("error", errorMsg);
            request.getRequestDispatcher("signup.jsp").forward(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("signup.jsp");
    }
}
