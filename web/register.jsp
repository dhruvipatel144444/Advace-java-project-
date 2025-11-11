<%-- 
    Document   : register
    Created on : 05-Nov-2025, 7:11:25 pm
    Author     : Aman
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Register - Cyber Awareness Portal</title>
  <link rel="stylesheet" href="css/register.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <link rel="stylesheet" href="css/style.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>

<body>
      <jsp:include page="sidebar.jsp" />
     <body>
 

  <!-- existing login/register form code here -->
</body>

  <div class="register-container">
    <div class="form-box">
      <h1><i class="fa-solid fa-user-shield"></i> Register</h1>
      <p>Create your account to access Cyber Awareness Portal</p>

      <% 
        String message = (String) request.getAttribute("message");
        if (message != null) { 
      %>
        <div class="alert"><%= message %></div>
      <% } %>

      <form action="<%=request.getContextPath()%>/RegisterServlet" method="post">

        <div class="input-group">
          <label><i class="fa-solid fa-user"></i> Full Name</label>
          <input type="text" name="name" required>
        </div>

        <div class="input-group">
          <label><i class="fa-solid fa-envelope"></i> Email</label>
          <input type="email" name="email" required>
        </div>

        <div class="input-group">
          <label><i class="fa-solid fa-lock"></i> Password</label>
          <input type="password" name="password" required>
        </div>

        <button type="submit" class="register-btn">Register</button>

        <p class="login-link">
          Already have an account? <a href="login.jsp">Login here</a>
        </p>
      </form>
    </div>
  </div>

     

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
