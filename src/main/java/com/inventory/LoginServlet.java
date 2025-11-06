package com.inventory;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.sql.*;

public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "SELECT role FROM users WHERE username=? AND password=?")) {

            ps.setString(1, username);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String role = rs.getString("role");
                    if ("EMPLOYEE".equalsIgnoreCase(role)) {
                        res.sendRedirect("employeeHome.jsp");
                    } else if ("USER".equalsIgnoreCase(role)) {
                        res.sendRedirect("userHome.jsp");
                    } else {
                        res.sendRedirect("login.jsp?error=1");
                    }
                } else {
                    res.sendRedirect("login.jsp?error=1");
                }
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
