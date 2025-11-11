<%-- 
    Document   : sidebar
    Created on : 06-Nov-2025, 3:17:44 pm
    Author     : Aman
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%-- sidebar.jsp --%>
<div id="sidebar" class="sidebar">
  <div class="sidebar-header">
      Sec<i class="fa-solid fa-shield-halved" style="color:#2563eb;"></i>re Intel
  </div>

  <ul class="nav-links">
    <li><a href="index.jsp"><i class="fa-solid fa-house"></i> Home</a></li>
    <li><a href="dashboard.jsp"><i class="fa-solid fa-chart-line"></i> Dashboard</a></li>
    <li><a href="videos.jsp"><i class="fa-solid fa-video"></i> Videos</a></li>
    <li><a href="review.jsp"><i class="fa-solid fa-comment"></i> Reviews</a></li>
    <li><a href="profile.jsp"><i class="fa-solid fa-user"></i> Profile</a></li>
    
    <li><a href="LogoutServlet"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
  </ul>
</div>
<!-- Top-right logo for SecureIntel -->
<div class="top-right-logo">
  <img src="images/logo.png" alt="SecureIntel Logo">
  
</div>

<!-- Sidebar Toggle Button -->
<div id="toggle-btn" class="toggle-btn">
  <span></span>
</div>

<!-- Overlay (when sidebar opens) -->
<div id="overlay" class="overlay"></div>

<!-- Font Awesome for icons -->
<link
  rel="stylesheet"
  href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"
/>


