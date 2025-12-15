<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up - Course Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            font-family: 'Inter', sans-serif;
        }
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
        }
        .signup-container {
            max-width: 500px;
            width: 100%;
        }
        .signup-card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            overflow: hidden;
        }
        .signup-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 50px 40px;
            text-align: center;
        }
        .signup-header h1 {
            font-size: 28px;
            font-weight: 700;
            margin: 15px 0 8px;
        }
        .signup-header p {
            margin: 0;
            opacity: 0.9;
            font-size: 15px;
        }
        .signup-body {
            padding: 50px 45px;
        }
        .form-label {
            font-weight: 500;
            color: #333;
            margin-bottom: 10px;
            font-size: 14px;
        }
        .form-control, .form-select {
            border-radius: 10px;
            padding: 14px 16px;
            border: 2px solid #e0e0e0;
            transition: all 0.3s ease;
            margin-bottom: 25px;
            font-size: 15px;
        }
        .form-control:focus, .form-select:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        .btn-signup {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            border-radius: 10px;
            padding: 16px;
            font-weight: 600;
            color: white;
            width: 100%;
            transition: transform 0.2s ease;
            margin-top: 15px;
            font-size: 16px;
        }
        .btn-signup:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
        }
        .signin-link {
            text-align: center;
            margin-top: 30px;
            padding-top: 30px;
            border-top: 1px solid #e0e0e0;
        }
        .signin-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s ease;
        }
        .signin-link a:hover {
            color: #764ba2;
        }
    </style>
</head>
<body>
    <div class="signup-container">
        <div class="signup-card">
            <div class="signup-header">
                <i class="bi bi-person-plus-fill" style="font-size: 50px;"></i>
                <h1>Create Account</h1>
                <p>Join our Course Management System</p>
            </div>
            <div class="signup-body">
                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-danger mb-4">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i>
                        <%= request.getAttribute("error") %>
                    </div>
                <% } %>
                <form action="signup" method="post">
                    <div class="mb-3">
                        <label for="name" class="form-label">Full Name</label>
                        <input type="text" class="form-control" id="name" name="name" placeholder="Enter your full name" required autofocus>
                    </div>
                    <div class="mb-3">
                        <label for="email" class="form-label">Email Address</label>
                        <input type="email" class="form-control" id="email" name="email" placeholder="your.email@example.com" required>
                    </div>
                    <div class="mb-3">
                        <label for="username" class="form-label">Username</label>
                        <input type="text" class="form-control" id="username" name="username" placeholder="Choose a username" required>
                    </div>
                    <div class="mb-3">
                        <label for="password" class="form-label">Password</label>
                        <input type="password" class="form-control" id="password" name="password" placeholder="Create a strong password" required>
                    </div>
                    <div class="mb-3">
                        <label for="userType" class="form-label">I am a</label>
                        <select class="form-select" id="userType" name="userType" required>
                            <option value="">Select your role</option>
                            <option value="student">Student</option>
                            <option value="teacher">Teacher</option>
                            <option value="admin">Administrator</option>
                        </select>
                    </div>
                    <button type="submit" class="btn btn-signup">
                        <i class="bi bi-person-check me-2"></i>Create Account
                    </button>
                </form>
                <div class="signin-link">
                    Already have an account? <a href="login.jsp">Sign in</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
