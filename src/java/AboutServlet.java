

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.*;
import java.util.*;
import java.sql.*;

public class AboutServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<String> initiatives = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cyberdb", "root", "password");
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT name FROM initiatives");
            while(rs.next()) {
                initiatives.add(rs.getString("name"));
            }
        } catch(Exception e) { e.printStackTrace(); }

        request.setAttribute("initiatives", initiatives);
        RequestDispatcher rd = request.getRequestDispatcher("about.jsp");
        rd.forward(request, response);
    }                                                                                                                           
}
