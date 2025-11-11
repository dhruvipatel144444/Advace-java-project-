<%@ page import="java.sql.*, com.cyberportal.util.DBConnection" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Manage Users - Admin Panel</title>
  <link rel="stylesheet" href="css/admin.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>

<%
  // ✅ Prevent cache
  response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
  response.setHeader("Pragma", "no-cache");
  response.setHeader("Expires", "0");

  // ✅ Check login session
  String username = (String) session.getAttribute("userName");
  String email = (String) session.getAttribute("userEmail");

  if (username == null || email == null) {
      response.sendRedirect("login.jsp");
      return;
  }
%>

<!-- Sidebar -->
<aside class="sidebar">
  <h2 class="sidebar-title"><i class="fa-solid fa-shield-halved"></i> Admin Panel</h2>
  <ul class="sidebar-menu">
    <li><a href="admin.jsp"><i class="fa-solid fa-gauge"></i> Dashboard</a></li>
    <li><a href="users.jsp" class="active"><i class="fa-solid fa-users"></i> Users</a></li>
    <li><a href="resources.jsp"><i class="fa-solid fa-layer-group"></i> Resources Management</a></li>
    <li><a href="adminReviews.jsp"><i class="fa-solid fa-star"></i> Reviews</a></li>
    <li><a href="LogoutServlet" class="logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
  </ul>
</aside>

<main class="dashboard">
  <section class="dashboard-header">
    <h1>All Registered Users</h1>
    <p>Manage registered users of your portal.</p>
  </section>

  <div class="table-wrapper">
    <table class="cyber-table">
      <thead>
        <tr>
          <th>ID</th>
          <th>Name</th>
          <th>Email</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        <%
          try {
              Connection conn = DBConnection.getConnection();
              PreparedStatement ps = conn.prepareStatement("SELECT * FROM users");
              ResultSet rs = ps.executeQuery();

              while (rs.next()) {
                  int id = rs.getInt("id");
                  String name = rs.getString("name");
                  String userEmail = rs.getString("email");
        %>
        <tr>
          <td><%= id %></td>
          <td><%= name %></td>
          <td><%= userEmail %></td>
          <td>
            <form action="DeleteUserServlet" method="post" style="display:inline;">
              <input type="hidden" name="id" value="<%= id %>">
              <button type="submit" class="delete-btn">Delete</button>
            </form>
          </td>
        </tr>
        <%
              }
              rs.close();
              ps.close();
              conn.close();
          } catch (Exception e) {
              e.printStackTrace();
          }
        %>
      </tbody>
    </table>
  </div>
</main>

</body>
</html>
