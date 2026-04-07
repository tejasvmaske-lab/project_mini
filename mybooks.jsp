<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Session Check
    Integer userId = (Integer) session.getAttribute("user_id");
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String url = "jdbc:mysql://localhost:3306/library_db?useSSL=false&serverTimezone=UTC";
    String dbUser = "root";
    String dbPassword = "Urus@0657"; 

    // Handle Return Request
    if (request.getParameter("return") != null) {
        int bookId = Integer.parseInt(request.getParameter("return"));
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, dbUser, dbPassword);
            
            // 1. Update book status
            PreparedStatement pst1 = con.prepareStatement("UPDATE books SET status='available' WHERE id = ?");
            pst1.setInt(1, bookId);
            pst1.executeUpdate();
            
            // 2. Clear borrowing
            PreparedStatement pst2 = con.prepareStatement("DELETE FROM issued_books WHERE user_id = ? AND book_id = ?");
            pst2.setInt(1, userId);
            pst2.setInt(2, bookId);
            pst2.executeUpdate();
            
            pst1.close();
            pst2.close();
            con.close();
            response.sendRedirect("mybooks.jsp");
            return;
        } catch(Exception e) {}
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Borrowed Books | Lumina Library</title>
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
            <li><a href="search.jsp" class="btn btn-outline">Browse Collection</a></li>
            <li><a href="logout.jsp" class="btn btn-outline"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
        </ul>
    </nav>

    <main style="padding: 3rem 5%;">
        <div style="margin-bottom: 2rem;">
            <h1>My Personal Shelf</h1>
            <p style="color: var(--text-muted);">Manage and return your borrowed books below.</p>
        </div>

        <div class="table-container glass-card">
            <table>
                <thead>
                    <tr>
                        <th>Title</th>
                        <th>Author</th>
                        <th>Borrowed Date</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            Connection con = DriverManager.getConnection(url, dbUser, dbPassword);
                            String sql = "SELECT b.id, b.title, b.author, ib.issue_date " +
                                         "FROM books b JOIN issued_books ib ON b.id = ib.book_id " +
                                         "WHERE ib.user_id = ?";
                            PreparedStatement pst = con.prepareStatement(sql);
                            pst.setInt(1, userId);
                            ResultSet rs = pst.executeQuery();
                            
                            boolean found = false;
                            while(rs.next()){
                                found = true;
                    %>
                    <tr>
                        <td style="font-weight: 500;"><%= rs.getString("title") %></td>
                        <td><%= rs.getString("author") %></td>
                        <td><%= rs.getTimestamp("issue_date") %></td>
                        <td>
                            <a href="mybooks.jsp?return=<%= rs.getInt("id") %>" 
                               class="btn btn-outline" 
                               style="padding: 0.5rem 1rem; font-size: 0.8rem; background: rgba(99, 102, 241, 0.1); color: var(--primary); border: 1px solid var(--primary);">
                                <i class="fas fa-undo"></i> Return Now
                            </a>
                        </td>
                    </tr>
                    <%      }
                            if(!found) {
                                out.println("<tr><td colspan='4' style='text-align: center; padding: 3rem; color: var(--text-muted);'><i class='fas fa-info-circle'></i> You haven't borrowed any books yet. <a href='search.jsp' style='color: var(--primary);'>Browse collection</a></td></tr>");
                            }
                            rs.close();
                            pst.close();
                            con.close();
                        } catch(Exception e) { e.printStackTrace(); }
                    %>
                </tbody>
            </table>
        </div>
    </main>
</body>
</html>
