<%-- 
    Document   : videos
    Created on : 07-Nov-2025, 3:50:44 am
    Author     : Aman
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Cyber Awareness Videos | SecureIntel</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>
    <%
  response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
  response.setHeader("Pragma", "no-cache");
  response.setHeader("Expires", "0");

  if (session.getAttribute("userName") == null) {
      response.sendRedirect("login.jsp");
      return;
  }
%>


    
    <%@ include file="sidebar.jsp" %>

    <!-- Top-right SecureIntel logo -->
    <a href="index.jsp" class="top-right-logo">
        <img src="images/logo.png" alt="SecureIntel Logo">
        
    </a>

    <main class="page-content">
        <section class="video-section">
            <h2 class="section-title">🎥 Cyber Awareness Training Videos</h2>
            <p class="video-subtext">
                Learn essential cybersecurity skills through these short, impactful tutorials.
            </p>

            <div class="video-grid">

                <!-- Video 1 -->
                <div class="video-card">
                    <iframe 
                        src="https://www.youtube.com/embed/HzS_O3fZwP4" 
                        title="How NOT to Store Passwords" 
                        frameborder="0" 
                        allowfullscreen>
                    </iframe>
                    <div class="video-info">
                        <h3>🔒 How NOT to Store Passwords!</h3>
                        <p>Learn secure password handling practices from cybersecurity experts.</p>
                    </div>
                </div>

                <!-- Video 2 -->
                <div class="video-card">
                    <iframe 
                        src="https://www.youtube.com/embed/8ZtInClXe1Q" 
                        title="Password Security Essentials" 
                        frameborder="0" 
                        allowfullscreen>
                    </iframe>
                    <div class="video-info">
                        <h3>🔐 Password Security Essentials</h3>
                        <p>Understand the importance of strong passwords and how to manage them safely.</p>
                    </div>
                </div>

                <!-- Video 3 -->
                <div class="video-card">
                    <iframe 
                        src="https://www.youtube.com/embed/OVzJtNdzX7M" 
                        title="Phishing Awareness" 
                        frameborder="0" 
                        allowfullscreen>
                    </iframe>
                    <div class="video-info">
                        <h3>🎣 Phishing Awareness</h3>
                        <p>Recognize fake emails and scams designed to steal your identity.</p>
                    </div>
                </div>

                <!-- Video 4 -->
                <div class="video-card">
                    <iframe 
                        src="https://www.youtube.com/embed/x1cX5LRtL-4" 
                        title="Safe Browsing Habits" 
                        frameborder="0" 
                        allowfullscreen>
                    </iframe>
                    <div class="video-info">
                        <h3>🌐 Safe Browsing Habits</h3>
                        <p>Learn to browse safely and protect your personal data from online threats.</p>
                    </div>
                </div>

            </div>
        </section>
    </main>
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






    <jsp:include page="footer.jsp" />
</body>
</html>

