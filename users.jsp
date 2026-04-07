<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Session & Role Check
    Integer userId = (Integer) session.getAttribute("user_id");
    String userRole = (String) session.getAttribute("user_role");
    if (userId == null || !"admin".equals(userRole)) {
        response.sendRedirect("login.jsp");
        return;
    }

    String url = "jdbc:mysql://localhost:3306/library_db?useSSL=false&serverTimezone=UTC";
    String dbUser = "root";
    String dbPassword = "Urus@0657"; 
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Users | Lumina Library</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <nav class="navbar">
        <div class="logo">
            <i class="fas fa-book-reader"></i>
            <span>Lumina Library</span>
        </div>
        <ul class="nav-links">
            <li><a href="dashboard.jsp">Dashboard</a></li>
            <li><a href="inventory.jsp" class="btn btn-outline">Inventory</a></li>
            <li><a href="logout.jsp" class="btn btn-outline"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
        </ul>
    </nav>

    <main style="padding: 3rem 5%;">
        <div style="margin-bottom: 2rem;">
            <h1>User Management</h1>
            <p style="color: var(--text-muted);">View all registered students and administrators.</p>
        </div>

        <div class="table-container glass-card">
            <table>
                <thead>
                    <tr>
                        <th>Full Name</th>
                        <th>Email</th>
                        <th>Role</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            Connection con = DriverManager.getConnection(url, dbUser, dbPassword);
                            Statement stmt = con.createStatement();
                            ResultSet rs = stmt.executeQuery("SELECT * FROM users ORDER BY role DESC, full_name ASC");
                            while(rs.next()){
                    %>
                    <tr>
                        <td style="font-weight: 500;"><%= rs.getString("full_name") %></td>
                        <td><%= rs.getString("email") %></td>
                        <td style="text-transform: uppercase; font-size: 0.8rem; font-weight: 700; letter-spacing: 1px;"><%= rs.getString("role") %></td>
                        <td><span class="badge badge-success">Active</span></td>
                    </tr>
                    <%      }
                            rs.close();
                            stmt.close();
                            con.close();
                        } catch(Exception e) { e.printStackTrace(); }
                    %>
                </tbody>
            </table>
        </div>
    </main>
</body>
</html>
