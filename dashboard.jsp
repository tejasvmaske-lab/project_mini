<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Session check
    Integer userId = (Integer) session.getAttribute("user_id");
    String userName = (String) session.getAttribute("user_name");
    String userRole = (String) session.getAttribute("user_role");

    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String url = "jdbc:mysql://localhost:3306/library_db?useSSL=false&serverTimezone=UTC";
    String dbUser = "root";
    String dbPassword = "Urus@0657"; 

    int totalBooks = 0;
    int issuedBooksCount = 0;
    int totalUsers = 0;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(url, dbUser, dbPassword);
        
        // Count stats
        Statement stmt = con.createStatement();
        ResultSet rs1 = stmt.executeQuery("SELECT COUNT(*) FROM books");
        if(rs1.next()) totalBooks = rs1.getInt(1);
        
        ResultSet rs2 = stmt.executeQuery("SELECT COUNT(*) FROM books WHERE status='issued'");
        if(rs2.next()) issuedBooksCount = rs2.getInt(1);
        
        ResultSet rs3 = stmt.executeQuery("SELECT COUNT(*) FROM users");
        if(rs3.next()) totalUsers = rs3.getInt(1);

        rs1.close();
        rs2.close();
        rs3.close();
        stmt.close();
        con.close();
    } catch(Exception e) {}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dashboard | Lumina Library</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <nav class="navbar">
        <div class="logo">
            <i class="fas fa-book-reader"></i>
            <span>Lumina Library</span>
        </div>
        <div style="display: flex; align-items: center; gap: 1.5rem;">
            <div style="text-align: right;">
                <div style="font-weight: 600; font-size: 0.9rem;"><%= userName %></div>
                <div style="font-size: 0.75rem; color: var(--text-muted); text-transform: uppercase;"><%= userRole %></div>
            </div>
            <a href="logout.jsp" class="btn btn-outline" style="padding: 0.5rem 1rem;">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>
        </div>
    </nav>

    <main style="padding: 3rem 5%;">
        <div style="margin-bottom: 2rem;">
            <h1 style="font-size: 2.5rem;">Welcome back, <%= userName %>!</h1>
            <p style="color: var(--text-muted);">Here's what's happening in your library today.</p>
        </div>

        <div class="stats-grid">
            <div class="stat-item">
                <span class="stat-label"><i class="fas fa-books"></i> Total Books</span>
                <span class="stat-value"><%= totalBooks %></span>
            </div>
            <div class="stat-item">
                <span class="stat-label"><i class="fas fa-hand-holding-heart"></i> Books Issued</span>
                <span class="stat-value"><%= issuedBooksCount %></span>
            </div>
            <% if("admin".equals(userRole)) { %>
            <div class="stat-item">
                <span class="stat-label"><i class="fas fa-users"></i> Registered Users</span>
                <span class="stat-value"><%= totalUsers %></span>
            </div>
            <% } %>
        </div>

        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 2rem;">
            <div class="glass-card">
                <h3>Quick Actions</h3>
                <div style="display: flex; flex-direction: column; gap: 1rem; margin-top: 1.5rem;">
                    <% if("admin".equals(userRole)) { %>
                    <a href="inventory.jsp" class="btn btn-primary" style="justify-content: flex-start;">
                        <i class="fas fa-plus"></i> Manage Inventory
                    </a>
                    <a href="users.jsp" class="btn btn-outline" style="justify-content: flex-start;">
                        <i class="fas fa-users-cog"></i> View All Users
                    </a>
                    <% } else { %>
                    <a href="search.jsp" class="btn btn-primary" style="justify-content: flex-start;">
                        <i class="fas fa-search"></i> Search & Borrow Books
                    </a>
                    <a href="mybooks.jsp" class="btn btn-outline" style="justify-content: flex-start;">
                        <i class="fas fa-book"></i> My Borrowed Books
                    </a>
                    <% } %>
                </div>
            </div>

            <div class="glass-card">
                <h3>System Announcement</h3>
                <p style="color: var(--text-muted); margin-top: 1.5rem; line-height: 1.6;">
                    The library is now digital! You can browse the entire collection and track your borrowed books from this dashboard.
                </p>
                <div style="margin-top: 1rem; font-size: 0.8rem; color: var(--primary);">
                    <i class="fas fa-info-circle"></i> Library hours: 9 AM - 6 PM
                </div>
            </div>
        </div>
    </main>
</body>
</html>
