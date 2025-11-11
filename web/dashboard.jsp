<%-- 
    Document   : dashboard
    Created on : 06-Nov-2025, 11:02:40 pm
    Author     : Aman
--%>
<%@ page import="java.sql.*, com.cyberportal.util.DBConnection" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Dashboard - Cyber Awareness Portal</title>
  <link rel="stylesheet" href="css/style.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>

  <%@ include file="sidebar.jsp" %>
<%
  response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
  response.setHeader("Pragma", "no-cache");
  response.setHeader("Expires", "0");

  if (session.getAttribute("userName") == null) {
      response.sendRedirect("login.jsp");
      return;
  }
%>

  <%
    String username = (String) session.getAttribute("userName");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String fullName = "";
    try {
        Connection conn = DBConnection.getConnection();
        PreparedStatement ps = conn.prepareStatement("SELECT name FROM users WHERE username = ?");
        ps.setString(1, username);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            fullName = rs.getString("name");
        }
        rs.close();
        ps.close();
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
  %>

  <main class="page-content">
    <section class="dashboard-container">
      <div class="welcome-card">
        <h1>Welcome, <%= fullName %> 👋</h1>
        <p>You're logged in to the <strong>Cyber Awareness Portal</strong>.</p>
        <p>Continue learning and improve your cybersecurity skills.</p>
      </div>

      <div class="dashboard-grid">
        <div class="dashboard-card">
          <i class="fa-solid fa-shield-halved icon"></i>
          <h3>Start Learning</h3>
          <p>Watch videos and enhance your knowledge.</p>
          <a href="videos.jsp" class="card-btn">Go to Videos</a>
        </div>

        <div class="dashboard-card">
          <i class="fa-solid fa-star icon"></i>
          <h3>Submit Review</h3>
          <p>Share your learning experience and feedback.</p>
          <a href="review.jsp" class="card-btn">Write Review</a>
        </div>

        <div class="dashboard-card">
          <i class="fa-solid fa-user icon"></i>
          <h3>Your Profile</h3>
          <p>View and manage your account information.</p>
          <a href="profile.jsp" class="card-btn">View Profile</a>
        </div>
      </div>
    </section>
  </main>

  <jsp:include page="footer.jsp" />
<script>
  const sidebar = document.getElementById("sidebar");
  const toggleBtn = document.getElementById("toggle-btn");
  const overlay = document.getElementById("overlay");

  toggleBtn.addEventListener("click", () => {
    sidebar.classList.toggle("open");
    overlay.classList.toggle("show");
  });

  overlay.addEventListener("click", () => {
    sidebar.classList.remove("open");
    overlay.classList.remove("show");
  });
</script>

</body>
</html>


    

