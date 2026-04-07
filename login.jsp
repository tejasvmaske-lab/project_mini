<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login | Lumina Library</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body style="justify-content: center; align-items: center; display: flex;">
    
    <div class="glass-card" style="width: 100%; max-width: 400px;">
        <div style="text-align: center; margin-bottom: 2rem;">
            <div class="logo" style="justify-content: center; margin-bottom: 1rem; font-size: 2rem;">
                <i class="fas fa-book-reader"></i>
            </div>
            <h2>Welcome Back</h2>
            <p style="color: var(--text-muted);">Sign in to access your library</p>
        </div>

        <form action="login.jsp" method="POST">
            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" name="email" id="email" class="form-control" placeholder="admin@library.com" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" name="password" id="password" class="form-control" placeholder="••••••••" required>
            </div>
            <button type="submit" name="login" class="btn btn-primary" style="width: 100%; margin-top: 1rem;">
                Sign In <i class="fas fa-sign-in-alt"></i>
            </button>
        </form>

        <div style="text-align: center; margin-top: 1.5rem; color: var(--text-muted);">
            Don't have an account? <a href="register.jsp" style="color: var(--primary); text-decoration: none;">Register here</a>
        </div>

        <%
            if ("POST".equalsIgnoreCase(request.getMethod())) {
                String email = request.getParameter("email");
                String password = request.getParameter("password");

                String url = "jdbc:mysql://localhost:3306/library_db?useSSL=false&serverTimezone=UTC";
                String dbUser = "root";
                String dbPassword = "Urus@0657"; 

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection(url, dbUser, dbPassword);
                    
                    String sql = "SELECT * FROM users WHERE email=? AND password=?";
                    PreparedStatement pst = con.prepareStatement(sql);
                    pst.setString(1, email);
                    pst.setString(2, password);
                    
                    ResultSet rs = pst.executeQuery();
                    
                    if(rs.next()){
                        session.setAttribute("user_id", rs.getInt("id"));
                        session.setAttribute("user_name", rs.getString("full_name"));
                        session.setAttribute("user_role", rs.getString("role"));
                        
                        response.sendRedirect("dashboard.jsp");
                    } else {
                        out.println("<div style='color: #ef4444; margin-top: 1rem; text-align: center; font-size: 0.9rem; background: rgba(239, 68, 68, 0.1); padding: 0.5rem; border-radius: 8px;'>❌ Invalid Email or Password!</div>");
                    }
                    
                    rs.close();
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
