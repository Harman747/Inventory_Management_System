package com.inventory;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;
import java.sql.*;

public class EditItemServlet extends HttpServlet {
  @Override protected void doPost(HttpServletRequest req, HttpServletResponse res)
      throws ServletException, IOException {
    int id = Integer.parseInt(req.getParameter("id"));
    String name = req.getParameter("name");
    var price = new java.math.BigDecimal(req.getParameter("price"));
    int qty = Integer.parseInt(req.getParameter("quantity"));

    try (var con = DBConnection.getConnection();
         var ps = con.prepareStatement("UPDATE items SET name=?, price=?, quantity=? WHERE id=?")) {
      ps.setString(1, name);
      ps.setBigDecimal(2, price);
      ps.setInt(3, qty);
      ps.setInt(4, id);
      ps.executeUpdate();
    } catch (Exception e) { throw new ServletException(e); }

    res.sendRedirect("editItem.jsp?id="+id+"&ok=1");
  }
}
