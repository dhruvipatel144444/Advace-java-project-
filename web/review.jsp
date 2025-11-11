<%-- 
    Document   : review
    Created on : 05-Nov-2025, 7:12:14 pm
    Author     : Aman
--%>

<%@ page import="java.sql.*, com.cyberportal.util.DBConnection" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>User Reviews - Cyber Awareness Portal</title>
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
    // ✅ Check login session
    String username = (String) session.getAttribute("userName");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // ✅ Fetch user_id from DB using name (matches your 'users' table)
    int userId = -1;
    try {
        Connection conn = DBConnection.getConnection();
        PreparedStatement ps = conn.prepareStatement("SELECT id FROM users WHERE name=?");
        ps.setString(1, username);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            userId = rs.getInt("id");
        }
        rs.close();
        ps.close();
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
  %>

  <main class="page-content">
    <section class="review-container">
      <h1 class="section-title"><i class="fa-solid fa-star"></i> Share Your Review</h1>
      <p class="section-subtitle">Tell us about your learning experience.</p>

      <!-- Review Form -->
      <form action="ReviewServlet" method="post" class="review-form">
        <input type="hidden" name="user_id" value="<%= userId %>">

        <label for="rating">Your Rating:</label>
        <div class="star-rating">
          <input type="radio" name="rating" value="5" id="star5"><label for="star5"><i class="fa fa-star"></i></label>
          <input type="radio" name="rating" value="4" id="star4"><label for="star4"><i class="fa fa-star"></i></label>
          <input type="radio" name="rating" value="3" id="star3"><label for="star3"><i class="fa fa-star"></i></label>
          <input type="radio" name="rating" value="2" id="star2"><label for="star2"><i class="fa fa-star"></i></label>
          <input type="radio" name="rating" value="1" id="star1"><label for="star1"><i class="fa fa-star"></i></label>
        </div>

        <textarea name="comment" placeholder="Write your review..." required></textarea>
        <button type="submit" class="btn-primary">Submit Review</button>
      </form>

      <hr class="divider">

      <!-- Display Reviews -->
      <h2 class="section-title">Recent Reviews</h2>

      <div class="review-list">
       <%
  Connection conn = DBConnection.getConnection();
  PreparedStatement ps = conn.prepareStatement(
    "SELECT u.name, r.rating, r.comment FROM review r JOIN users u ON r.id = u.id WHERE r.status='approved' ORDER BY r.id DESC"
  );
  ResultSet rs = ps.executeQuery();
  while (rs.next()) {
%>
  <div class="review-card">
    <h4><%= rs.getString("name") %></h4>
    <p>⭐ <%= rs.getString("rating") %>/5</p>
    <p><%= rs.getString("comment") %></p>
  </div>
<% } rs.close(); ps.close(); conn.close(); %>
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
