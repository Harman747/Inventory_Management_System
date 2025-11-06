package com.inventory;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;
import java.sql.*;

public class FindItemServlet extends HttpServlet {
  @Override protected void doGet(HttpServletRequest req, HttpServletResponse res)
      throws ServletException, IOException {
    String id = req.getParameter("id");
    if (id == null || id.isBlank()) {
      res.sendRedirect("editItem.jsp");
      return;
    }

    try (var con = DBConnection.getConnection();
         var ps = con.prepareStatement("SELECT name,price,quantity FROM items WHERE id=?")) {
      ps.setInt(1, Integer.parseInt(id));
      try (var rs = ps.executeQuery()) {
        if (rs.next()) {
          req.setAttribute("name", rs.getString("name"));
          req.setAttribute("price", rs.getBigDecimal("price"));
          req.setAttribute("quantity", rs.getInt("quantity"));
        }
      }
    } catch (Exception e) { throw new ServletException(e); }

    req.getRequestDispatcher("editItem.jsp?id="+id).forward(req,res);
  }
}
