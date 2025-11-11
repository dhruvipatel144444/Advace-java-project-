package com.cyberportal.servlet;

import com.cyberportal.util.DBConnection;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.*;

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            // ✅ Super Admin Login
            if (email.equals("admin123@gmail.com") && password.equals("Admin@123")) {
                HttpSession session = request.getSession();
                session.setAttribute("userName", "admin");
                session.setAttribute("userEmail", email);
                session.setAttribute("userPassword", password);
                response.sendRedirect("admin.jsp");
                return;
            }

            // ✅ Normal admin login (from DB)
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "SELECT * FROM adminreg WHERE email = ? AND password = ?"
            );
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String name = rs.getString("name");
                int id = rs.getInt("id");

                HttpSession session = request.getSession();
                session.setAttribute("userId", id);
                session.setAttribute("userName", name);
                session.setAttribute("userEmail", email);
                session.setAttribute("userPassword", password);

                // ✅ Redirect to admin.jsp after login
                response.sendRedirect("admin.jsp");
            } else {
                request.setAttribute("errorMessage", "Invalid Email or Password!");
                RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
                rd.forward(request, response);
            }

            rs.close();
            ps.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
