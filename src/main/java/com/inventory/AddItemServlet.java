package com.inventory;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

public class AddItemServlet extends HttpServlet {
  @Override
  protected void doPost(HttpServletRequest req, HttpServletResponse res)
      throws ServletException, IOException {

    String name = req.getParameter("name");
    String priceStr = req.getParameter("price");
    String qtyStr = req.getParameter("quantity");

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(
             "INSERT INTO items(name, price, quantity) VALUES(?,?,?)")) {

      ps.setString(1, name);
      ps.setBigDecimal(2, new java.math.BigDecimal(priceStr));
      ps.setInt(3, Integer.parseInt(qtyStr));
      ps.executeUpdate();

      res.sendRedirect("addItem.jsp?ok=1");
    } catch (Exception e) {
      throw new ServletException(e);
    }
  }
}
