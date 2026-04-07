<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register | Lumina Library</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body style="justify-content: center; align-items: center; display: flex;">
    
    <div class="glass-card" style="width: 100%; max-width: 450px;">
        <div style="text-align: center; margin-bottom: 2rem;">
            <div class="logo" style="justify-content: center; margin-bottom: 1rem; font-size: 2rem;">
                <i class="fas fa-user-plus"></i>
            </div>
            <h2>Create Account</h2>
            <p style="color: var(--text-muted);">Join our community today</p>
        </div>

        <form action="register.jsp" method="POST">
            <div class="form-group">
                <label for="full_name">Full Name</label>
                <input type="text" name="full_name" id="full_name" class="form-control" placeholder="John Doe" required>
            </div>
            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" name="email" id="email" class="form-control" placeholder="john@example.com" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" name="password" id="password" class="form-control" placeholder="••••••••" required>
            </div>
            <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 1rem;">
                Create Account <i class="fas fa-plus-circle"></i>
            </button>
        </form>

        <div style="text-align: center; margin-top: 1.5rem; color: var(--text-muted);">
            Already have an account? <a href="login.jsp" style="color: var(--primary); text-decoration: none;">Sign in</a>
        </div>

        <%
            if ("POST".equalsIgnoreCase(request.getMethod())) {
                String fullName = request.getParameter("full_name");
                String email = request.getParameter("email");
                String password = request.getParameter("password");

                String url = "jdbc:mysql://localhost:3306/library_db?useSSL=false&serverTimezone=UTC";
                String dbUser = "root";
                String dbPassword = "Urus@0657"; 

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection(url, dbUser, dbPassword);
                    
                    String sql = "INSERT INTO users (full_name, email, password, role) VALUES (?, ?, ?, 'student')";
                    PreparedStatement pst = con.prepareStatement(sql);
                    pst.setString(1, fullName);
                    pst.setString(2, email);
                    pst.setString(3, password);
                    
                    int rowCount = pst.executeUpdate();
                    
                    if(rowCount > 0){
                        out.println("<div style='color: #22c55e; margin-top: 1rem; text-align: center; font-size: 0.9rem;'>✅ Registration Successful! <a href='login.jsp'>Login here</a></div>");
                    } else {
                        out.println("<div style='color: #ef4444; margin-top: 1rem; text-align: center; font-size: 0.9rem;'>❌ Registration Failed!</div>");
                    }
                    
                    pst.close();
                    con.close();
                    
                } catch(Exception e){
                    out.println("<div style='color: #ef4444; margin-top: 1rem; text-align: center; font-size: 0.8rem;'>Error: " + e.getMessage() + "</div>");
                }
            }
        %>
    </div>
</body>
</html>
