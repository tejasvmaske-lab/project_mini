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

    // Handle Borrow Request
    if (request.getParameter("borrow") != null) {
        int bookId = Integer.parseInt(request.getParameter("borrow"));
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, dbUser, dbPassword);
            
            // Start Transaction logic (simulated for simple explanation)
            // 1. Update book status
            PreparedStatement pst1 = con.prepareStatement("UPDATE books SET status='issued' WHERE id = ? AND status='available'");
            pst1.setInt(1, bookId);
            int updated = pst1.executeUpdate();
            
            if(updated > 0) {
                // 2. Record borrowing
                PreparedStatement pst2 = con.prepareStatement("INSERT INTO issued_books (user_id, book_id) VALUES (?, ?)");
                pst2.setInt(1, userId);
                pst2.setInt(2, bookId);
                pst2.executeUpdate();
                pst2.close();
            }
            
            pst1.close();
            con.close();
            response.sendRedirect("mybooks.jsp");
            return;
        } catch(Exception e) {}
    }

    String searchQuery = request.getParameter("query") != null ? request.getParameter("query") : "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Search Books | Lumina Library</title>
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
            <li><a href="mybooks.jsp" class="btn btn-outline">My Books</a></li>
            <li><a href="logout.jsp" class="btn btn-outline"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
        </ul>
    </nav>

    <main style="padding: 3rem 5%;">
        <div style="margin-bottom: 2rem;">
            <h1>Browse Collection</h1>
            <p style="color: var(--text-muted);">Find your next read from our extensive catalog.</p>
        </div>

        <form action="search.jsp" method="GET" style="margin-bottom: 3rem;">
            <div style="display: flex; gap: 1rem; max-width: 600px;">
                <input type="text" name="query" value="<%= searchQuery %>" class="form-control" placeholder="Search by title, author, or ISBN..." style="padding: 1rem;">
                <button type="submit" class="btn btn-primary" style="padding: 0 2rem;">Search <i class="fas fa-search"></i></button>
            </div>
        </form>

        <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 2rem;">
            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection(url, dbUser, dbPassword);
                    String sql = "SELECT * FROM books WHERE (title LIKE ? OR author LIKE ? OR isbn LIKE ?) AND status='available'";
                    PreparedStatement pst = con.prepareStatement(sql);
                    pst.setString(1, "%" + searchQuery + "%");
                    pst.setString(2, "%" + searchQuery + "%");
                    pst.setString(3, "%" + searchQuery + "%");
                    ResultSet rs = pst.executeQuery();
                    
                    boolean found = false;
                    while(rs.next()){
                        found = true;
            %>
            <div class="glass-card" style="padding: 1.5rem; transition: transform 0.3s ease;">
                <div style="height: 4px; width: 40px; background: var(--grad-indigo); border-radius: 2px; margin-bottom: 1rem;"></div>
                <h4 style="margin-bottom: 0.5rem; font-size: 1.2rem;"><%= rs.getString("title") %></h4>
                <p style="color: var(--text-muted); font-size: 0.9rem; margin-bottom: 1rem;"><i class="fas fa-pen-nib"></i> <%= rs.getString("author") %></p>
                <div style="display: flex; justify-content: space-between; align-items: center; border-top: 1px solid var(--border-glass); padding-top: 1rem; margin-top: 1rem;">
                    <span style="font-size: 0.8rem; color: var(--text-muted);">ISBN: <%= rs.getString("isbn") %></span>
                    <a href="search.jsp?borrow=<%= rs.getInt("id") %>" class="btn btn-primary btn-sm" style="padding: 0.5rem 1rem; font-size: 0.8rem;">
                        Borrow <i class="fas fa-hand-holding"></i>
                    </a>
                </div>
            </div>
            <%
                    }
                    if(!found) {
                        out.println("<div style='grid-column: 1/-1; text-align: center; padding: 4rem; color: var(--text-muted);'><i class='fas fa-search' style='font-size: 3rem; margin-bottom: 1rem; opacity: 0.3;'></i><br>No books found matching your query.</div>");
                    }
                    rs.close();
                    pst.close();
                    con.close();
                } catch(Exception e) { e.printStackTrace(); }
            %>
        </div>
    </main>
</body>
</html>
