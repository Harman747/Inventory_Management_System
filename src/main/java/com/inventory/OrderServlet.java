package com.inventory;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;
import java.sql.*;

public class OrderServlet extends HttpServlet {
  @Override protected void doPost(HttpServletRequest req, HttpServletResponse res)
      throws ServletException, IOException {
    int id = Integer.parseInt(req.getParameter("id"));
    int qty = Integer.parseInt(req.getParameter("qty"));

    try (var con = DBConnection.getConnection()) {
      con.setAutoCommit(false);

      int available = 0;
      java.math.BigDecimal price = java.math.BigDecimal.ZERO;

      try (var ps = con.prepareStatement("SELECT quantity,price FROM items WHERE id=? FOR UPDATE")) {
        ps.setInt(1, id);
        try (var rs = ps.executeQuery()) {
          if (rs.next()) {
            available = rs.getInt("quantity");
            price = rs.getBigDecimal("price");
          } else {
            con.rollback();
            res.sendRedirect("ViewItemsUser?err=Item%20not%20found");
            return;
          }
        }
      }

      if (qty > available) {
        con.rollback();
        res.sendRedirect("ViewItemsUser?err=Only%20"+available+"%20in%20stock");
        return;
      }

      try (var ps = con.prepareStatement(
              "UPDATE items SET quantity = quantity - ? WHERE id=? AND quantity >= ?")) {
        ps.setInt(1, qty);
        ps.setInt(2, id);
        ps.setInt(3, qty);
        int rows = ps.executeUpdate();
        if (rows == 0) {
          con.rollback();
          res.sendRedirect("ViewItemsUser?err=Stock%20changed.%20Try%20again");
          return;
        }
      }

      con.commit();
      var total = price.multiply(new java.math.BigDecimal(qty));
      res.sendRedirect("ViewItemsUser?ok=Order%20placed!%20Total:%20"+total);
    } catch (Exception e) { throw new ServletException(e); }
  }
}
