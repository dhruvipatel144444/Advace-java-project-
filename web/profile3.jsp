<%-- 
    Document   : profile
    Created on : 05-Nov-2025, 7:11:50 pm
    Author     : Aman
--%>




<<%@ page import="java.sql.*, com.cyberportal.util.DBConnection" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>User Profile - Cyber Awareness Portal</title>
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
    String email = "";

    try {
        Connection conn = DBConnection.getConnection();
        PreparedStatement ps = conn.prepareStatement("SELECT name, email FROM users WHERE username = ?");
        ps.setString(1, username);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            fullName = rs.getString("name");
            email = rs.getString("email");
        }

        rs.close();
        ps.close();
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
  %>

  <main class="page-content">
    <section class="profile-container">
      <div class="profile-card">
        <div class="profile-avatar">
          <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" alt="User Avatar">
        </div>

        <h2><%= fullName %></h2>
        <p class="role">Cyber Awareness Learner</p>

        <div class="profile-info">
          <h3>Account Information</h3>
          <p><strong>Username:</strong> <%= username %></p>
          <p><strong>Email:</strong> <%= email %></p>
        </div>

        <div class="progress-section">
          <h3>Learning Progress</h3>
          <div class="progress-bar">
            <div class="progress-fill" style="width:70%;"></div>
          </div>
          <p>Cyber Awareness Modules Completed</p>
        </div>

        <a href="review.jsp" class="btn-primary" style="margin-top:20px;">Share Your Feedback</a>
      </div>
    </section>
  </main>

  <jsp:include page="footer_1.jsp" />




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

