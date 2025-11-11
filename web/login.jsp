<%-- 
    Document   : login
    Created on : 05-Nov-2025, 7:11:03 pm
    Author     : Aman
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - SecureIntel</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>

    <%@ include file="sidebar.jsp" %>
<body>


  <!-- existing login/register form code here -->
</body>

    <main class="page-content">
        <section class="auth-container">
            <div class="auth-box">
                <h2>Login to Your Account</h2>
                <p class="auth-subtext">Welcome back! Please log in to continue learning securely.</p>

                <form action="LoginServlet" method="post" class="auth-form">
                    <div class="input-group">
                        <label for="email"><i class="fa-solid fa-envelope"></i> Email</label>
                        <input type="email" id="email" name="email" placeholder="Enter your email" required>
                    </div>

                    <div class="input-group">
                        <label for="password"><i class="fa-solid fa-lock"></i> Password</label>
                        <input type="password" id="password" name="password" placeholder="Enter your password" required>
                    </div>

                    <button type="submit" class="btn-primary">Login</button>
                </form>

                <p class="auth-alt">
                    Don’t have an account?
                    <a href="register.jsp" class="link">Register here</a>
                </p>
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

