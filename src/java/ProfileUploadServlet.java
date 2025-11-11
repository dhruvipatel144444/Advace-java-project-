

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.nio.file.*;
import java.sql.*;

@WebServlet("/ProfileUploadServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,  // 1 MB
    maxFileSize = 1024 * 1024 * 10,   // 10 MB
    maxRequestSize = 1024 * 1024 * 20 // 20 MB
)
public class ProfileUploadServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String userEmail = (String) session.getAttribute("userEmail");
        if(userEmail == null) {
            response.sendRedirect("signin.jsp");
            return;
        }

        try {
            Part filePart = request.getPart("profilePic");
            if(filePart != null && filePart.getSize() > 0){
                String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();

                // Create uploads folder if missing
                String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
                File uploadDir = new File(uploadPath);
                if(!uploadDir.exists()) uploadDir.mkdir();

                // Save uploaded file
                filePart.write(uploadPath + File.separator + fileName);

                // Update database
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/ajt_project?useSSL=false&allowPublicKeyRetrieval=true",
                        "root", "");
                    PreparedStatement pst = conn.prepareStatement("UPDATE users SET profile=? WHERE email=?");
                    pst.setString(1, fileName);
                    pst.setString(2, userEmail);
                    pst.executeUpdate();
                    pst.close();
                    conn.close();

                    // Update session attribute
                    session.setAttribute("profile", fileName);

                } catch(Exception e) {
                    e.printStackTrace();
                }
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        // Redirect back to profile page after upload
        response.sendRedirect("profile.jsp");
    }
}
