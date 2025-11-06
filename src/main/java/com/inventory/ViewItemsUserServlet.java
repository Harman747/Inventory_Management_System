package com.inventory;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

public class ViewItemsUserServlet extends HttpServlet {
  public static class Item {
    public int id; public String name; public java.math.BigDecimal price; public int quantity;
    public Item(int id,String name,java.math.BigDecimal price,int quantity){
      this.id=id; this.name=name; this.price=price; this.quantity=quantity;
    }
  }

  @Override protected void doGet(HttpServletRequest req, HttpServletResponse res)
      throws ServletException, IOException {

    List<Item> items = new ArrayList<>();
    try (var con = DBConnection.getConnection();
         var ps = con.prepareStatement("SELECT id,name,price,quantity FROM items ORDER BY id DESC");
         var rs = ps.executeQuery()) {
      while (rs.next()) {
        items.add(new Item(
          rs.getInt("id"),
          rs.getString("name"),
          rs.getBigDecimal("price"),
          rs.getInt("quantity")));
      }
    } catch (Exception e) { throw new ServletException(e); }

    req.setAttribute("items", items);
    req.getRequestDispatcher("viewItemsUser.jsp").forward(req, res);
  }
}
