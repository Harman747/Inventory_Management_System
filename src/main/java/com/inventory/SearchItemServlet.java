package com.inventory;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;
import java.sql.*;

public class SearchItemServlet extends HttpServlet {
  @Override protected void doGet(HttpServletRequest req, HttpServletResponse res)
      throws ServletException, IOException {
    String idStr = req.getParameter("id");
    if (idStr == null || idStr.isBlank()) { res.sendRedirect("searchItem.jsp"); return; }

    try (var con = DBConnection.getConnection();
         var ps = con.prepareStatement("SELECT id,name,price,quantity FROM items WHERE id=?")) {
      ps.setInt(1, Integer.parseInt(idStr));
      try (var rs = ps.executeQuery()) {
        if (rs.next()) {
          req.setAttribute("found","yes");
          req.setAttribute("id", rs.getInt("id"));
          req.setAttribute("name", rs.getString("name"));
          req.setAttribute("price", rs.getBigDecimal("price"));
          req.setAttribute("quantity", rs.getInt("quantity"));
        } else {
          req.setAttribute("found","no");
        }
      }
    } catch (Exception e) { throw new ServletException(e); }

    req.getRequestDispatcher("searchItem.jsp").forward(req,res);
  }
}
