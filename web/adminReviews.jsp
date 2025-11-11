<%@ page import="java.sql.*, com.cyberportal.util.DBConnection" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin - Manage Reviews</title>
  <link rel="stylesheet" href="css/admin.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>

<aside class="sidebar">
  <h2 class="sidebar-title"><i class="fa-solid fa-shield-halved"></i> Admin Panel</h2>
  <ul class="sidebar-menu">
    <li><a href="admin.jsp"><i class="fa-solid fa-gauge"></i> Dashboard</a></li>
    <li><a href="users.jsp"><i class="fa-solid fa-users"></i> Users</a></li>
    <li><a href="resources.jsp"><i class="fa-solid fa-layer-group"></i> Resources Management</a></li>
    <li><a href="adminReviews.jsp" class="active"><i class="fa-solid fa-star"></i> Reviews</a></li>
    <li><a href="LogoutServlet" class="logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
  </ul>
</aside>

<main class="dashboard">
<div class="admin-content">
  <h2>Manage User Reviews</h2>

  <table class="admin-table">
    <thead>
      <tr>
        <th>ID</th>
        <th>User</th>
        <th>Rating</th>
        <th>Comment</th>
        <th>Status</th>
        <th>Action</th>
      </tr>
    </thead>
    <tbody>
     <%
try (Connection conn = DBConnection.getConnection()) {
    String sql = "SELECT id, name, email, rating, status, comment, created_at FROM review ORDER BY id DESC";
    PreparedStatement ps = conn.prepareStatement(sql);
    ResultSet rs = ps.executeQuery();

    boolean hasData = false;

    while (rs.next()) {
        hasData = true;
%>
<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("email") %></td>
    <td><%= rs.getInt("rating") %></td>
    <td class="<%= rs.getString("status") %>"><%= rs.getString("status") %></td>
    <td><%= rs.getString("comment") %></td>
    <td>
        <% if ("pending".equalsIgnoreCase(rs.getString("status"))) { %>
            <a href="ReviewActionServlet?action=approve&id=<%= rs.getInt("id") %>" class="approve-btn">Approve</a><br><br>
            <a href="ReviewActionServlet?action=reject&id=<%= rs.getInt("id") %>" class="reject-btn">Reject</a>
        <% } else { %>
            <a href="ReviewActionServlet?action=delete&id=<%= rs.getInt("id") %>" class="delete-btn">Delete</a>
        <% } %>
    </td>
</tr>
<%
    }

    if (!hasData) {
%>
<tr><td colspan="7" style="text-align:center;color:red;">No reviews found!</td></tr>
<%
    }

    rs.close();
    ps.close();
} catch (Exception e) {
    out.println("<tr><td colspan='7' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
    e.printStackTrace();
}
%>

    </tbody>
  </table>
</div>
</main>

</body>
</html>
