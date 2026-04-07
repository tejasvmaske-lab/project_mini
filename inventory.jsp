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

    // Handle Deletion
    if (request.getParameter("delete") != null) {
        int bookId = Integer.parseInt(request.getParameter("delete"));
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, dbUser, dbPassword);
            PreparedStatement pst = con.prepareStatement("DELETE FROM books WHERE id = ?");
            pst.setInt(1, bookId);
            pst.executeUpdate();
            con.close();
        } catch(Exception e) {}
    }

    // Handle Addition
    if (request.getParameter("addBook") != null) {
        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String isbn = request.getParameter("isbn");
        String genre = request.getParameter("genre");
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, dbUser, dbPassword);
            PreparedStatement pst = con.prepareStatement("INSERT INTO books (title, author, isbn, genre) VALUES (?, ?, ?, ?)");
            pst.setString(1, title);
            pst.setString(2, author);
            pst.setString(3, isbn);
            pst.setString(4, genre);
            pst.executeUpdate();
            con.close();
        } catch(Exception e) {}
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Inventory | Lumina Library</title>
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
            <li><a href="logout.jsp" class="btn btn-outline"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
        </ul>
    </nav>

    <main style="padding: 3rem 5%;">
        <div style="display: flex; justify-content: space-between; align-items: flex-end; margin-bottom: 2rem;">
            <div>
                <h1>Management Console</h1>
                <p style="color: var(--text-muted);">View and manage the library's collection.</p>
            </div>
            <button onclick="document.getElementById('addModal').style.display='flex'" class="btn btn-primary">
                <i class="fas fa-plus"></i> Add New Book
            </button>
        </div>

        <div class="table-container glass-card">
            <table>
                <thead>
                    <tr>
                        <th>Title</th>
                        <th>Author</th>
                        <th>ISBN</th>
                        <th>Genre</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            Connection con = DriverManager.getConnection(url, dbUser, dbPassword);
                            Statement stmt = con.createStatement();
                            ResultSet rs = stmt.executeQuery("SELECT * FROM books ORDER BY id DESC");
                            while(rs.next()){
                    %>
                    <tr>
                        <td style="font-weight: 500;"><%= rs.getString("title") %></td>
                        <td><%= rs.getString("author") %></td>
                        <td style="font-family: monospace;"><%= rs.getString("isbn") %></td>
                        <td><%= rs.getString("genre") %></td>
                        <td>
                            <% String status = rs.getString("status"); %>
                            <span class="badge <%= "available".equals(status) ? "badge-success" : "badge-warning" %>">
                                <%= status.substring(0, 1).toUpperCase() + status.substring(1) %>
                            </span>
                        </td>
                        <td>
                            <a href="inventory.jsp?delete=<%= rs.getInt("id") %>" 
                               onclick="return confirm('Are you sure?')"
                               style="color: #ef4444; font-size: 1.1rem;"><i class="fas fa-trash"></i></a>
                        </td>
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

        <!-- Add Book Modal -->
        <div id="addModal" style="display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.8); z-index:1000; justify-content:center; align-items:center; backdrop-filter: blur(4px);">
            <div class="glass-card" style="width: 100%; max-width: 500px; position: relative;">
                <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 2rem;">
                    <h3>Add New Book Entry</h3>
                    <button onclick="document.getElementById('addModal').style.display='none'" style="background:none; border:none; color:white; font-size:1.5rem; cursor:pointer;"><i class="fas fa-times"></i></button>
                </div>
                <form action="inventory.jsp" method="POST">
                    <div class="form-group">
                        <label>Book Title</label>
                        <input type="text" name="title" class="form-control" placeholder="e.g. The Art of Computer Programming" required>
                    </div>
                    <div class="form-group">
                        <label>Author</label>
                        <input type="text" name="author" class="form-control" placeholder="e.g. Donald Knuth" required>
                    </div>
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                        <div class="form-group">
                            <label>ISBN</label>
                            <input type="text" name="isbn" class="form-control" placeholder="978-..." required>
                        </div>
                        <div class="form-group">
                            <label>Genre</label>
                            <input type="text" name="genre" class="form-control" placeholder="e.g. Education">
                        </div>
                    </div>
                    <button type="submit" name="addBook" value="true" class="btn btn-primary" style="width: 100%; margin-top: 1rem;">
                        Confirm Addition <i class="fas fa-check-circle"></i>
                    </button>
                </form>
            </div>
        </div>
    </main>
</body>
</html>
