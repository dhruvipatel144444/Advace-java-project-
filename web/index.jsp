<%-- 
    Document   : index
    Created on : 05-Nov-2025, 7:10:30 pm
    Author     : Aman
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Cyber Awareness Training Portal</title>
    <link rel="stylesheet" href="css/style.css">
    
</head>

<body>
    <!-- Put this right after <body> tag -->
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

    <section class="hero-section">
        <h1 class="glow-text">Stay Safe Online 💻</h1>
        <p>Learn cyber awareness, protect your privacy, and defend against online threats.</p>
        <a href="register.jsp" class="cyber-button">Join Now</a>

    </section>

    <section class="video-section">
        <h2 class="neon-subtitle">🧠 Cyber Awareness Blogs</h2>

        <div class="blog-grid">
            <div class="blog-card">
                <h3>🔒 Password Security: The First Line of Defense</h3>
                <p>Learn how to create strong passwords and protect your online accounts from brute-force attacks.</p>
                <a href="#" class="read-btn">Read More</a>
            </div>

            <div class="blog-card">
                <h3>🧑‍💻 Phishing Awareness</h3>
                <p>Recognize fake emails, links, and messages designed to steal your data and identity.</p>
                <a href="#" class="read-btn">Read More</a>
            </div>

            <div class="blog-card">
                <h3>🌐 Safe Browsing Habits</h3>
                <p>Browse securely, avoid malicious websites, and understand how trackers work online.</p>
                <a href="#" class="read-btn">Read More</a>
            </div>

            <div class="blog-card">
                <h3>🧩 Two-Factor Authentication (2FA)</h3>
                <p>Why 2FA adds an extra shield of protection and how to enable it for your accounts.</p>
                <a href="#" class="read-btn">Read More</a>
            </div>

            <div class="blog-card">
                <h3>🕵️‍♂️ Social Engineering Scams</h3>
                <p>Stay alert against manipulation tactics used by hackers to trick people into giving up data.</p>
                <a href="#" class="read-btn">Read More</a>
            </div>
        </div>
    </section>
    
    <!-- ===== Cyber Awareness Training Videos ===== -->
<section class="video-section">
  <h2 class="neon-subtitle">🎥 Cyber Awareness Training Videos</h2>
  <p class="video-subtext">
    Watch and learn the best cybersecurity practices to stay safe online.
  </p>

  <div class="video-grid">
    
    <!-- Video 1 -->
    <div class="video-card">
      <iframe
        src="https://www.youtube.com/embed/HzS_O3fZwP4"
        title="How NOT to Store Passwords! - Computerphile"
        frameborder="0"
        allowfullscreen
      ></iframe>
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
        allowfullscreen
      ></iframe>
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
        allowfullscreen
      ></iframe>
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
        allowfullscreen
      ></iframe>
      <div class="video-info">
        <h3>🌐 Safe Browsing Habits</h3>
        <p>Learn to browse safely and protect your personal data from online threats.</p>
      </div>
    </div>

  </div>
</section>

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






    <jsp:include page="footer_1.jsp" />
    <script src="js/background.js"></script>

</body>
</html>
