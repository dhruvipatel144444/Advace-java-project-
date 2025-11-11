<%@ page import="java.sql.*, com.cyberportal.util.DBConnection" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin Panel - Cyber Awareness Portal</title>
  <link rel="stylesheet" href="css/admin.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>
    
  <%
  // ✅ Prevent caching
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

<!-- ===== Sidebar ===== -->
<aside class="sidebar">
  <h2 class="sidebar-title"><i class="fa-solid fa-shield-halved"></i> Admin Panel</h2>
  <ul class="sidebar-menu">
    <li><a href="admin.jsp" class="active"><i class="fa-solid fa-gauge"></i> Dashboard</a></li>
    <li><a href="users.jsp"><i class="fa-solid fa-users"></i> Users</a></li>
    <li><a href="resources.jsp"><i class="fa-solid fa-layer-group"></i> Resources Management</a></li>
    <li><a href="adminReviews.jsp"><i class="fa-solid fa-star"></i> Reviews</a></li>
    <li><a href="LogoutServlet" class="logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
  </ul>
</aside>

<!-- ===== Dashboard ===== -->
<main class="dashboard">
  <%
      int totalUsers = 0;
      int totalReviews = 0;
      int totalResources = 0;

      try {
          Connection conn = DBConnection.getConnection();

          // ✅ Fetch total users from 'users' table
          PreparedStatement ps1 = conn.prepareStatement("SELECT COUNT(*) AS total FROM users");
          ResultSet rs1 = ps1.executeQuery();
          if (rs1.next()) totalUsers = rs1.getInt("total");
          rs1.close();
          ps1.close();

          // ✅ Fetch total reviews from 'review' table
          PreparedStatement ps2 = conn.prepareStatement("SELECT COUNT(*) AS total FROM review");
          ResultSet rs2 = ps2.executeQuery();
          if (rs2.next()) totalReviews = rs2.getInt("total");
          rs2.close();
          ps2.close();

          // ✅ You can replace this with a real resources table if exists
          totalResources = 8;

          conn.close();
      } catch (Exception e) {
          e.printStackTrace();
      }
  %>

  <section class="dashboard-header">
    <h1>Welcome, <%= username %></h1>
    <p>Manage your portal users, reviews, and resources efficiently.</p>
  </section>

  <section class="dashboard-cards">
    <!-- Total Users Card -->
    <div class="card">
      <div class="card-icon"><i class="fa-solid fa-users"></i></div>
      <div class="card-info">
        <h4>Total Users</h4>
        <h2><%= totalUsers %></h2>
      </div>
    </div>

    <!-- Total Reviews Card -->
    <div class="card">
      <div class="card-icon"><i class="fa-solid fa-star"></i></div>
      <div class="card-info">
        <h4>Total Reviews</h4>
        <h2><%= totalReviews %></h2>
      </div>
    </div>

    <!-- Total Resources Card -->
    <div class="card">
      <div class="card-icon"><i class="fa-solid fa-pen-nib"></i></div>
      <div class="card-info">
        <h4>Total Resources</h4>
        <h2><%= totalResources %></h2>
      </div>
    </div>
  </section>
</main>

</body>
</html>
