package com.inventory;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class OrderItemServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
        int qty = Integer.parseInt(req.getParameter("qty"));

        try (Connection con = DBConnection.getConnection()) {
            // Check available stock
            PreparedStatement ps = con.prepareStatement("SELECT quantity, price FROM items WHERE id=?");
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                int available = rs.getInt("quantity");
                if(qty > available) {
                    res.sendRedirect("viewItemsUser.jsp?error=stock");
                    return;
                }

                // Update stock
                PreparedStatement upd = con.prepareStatement("UPDATE items SET quantity = quantity - ? WHERE id=?");
                upd.setInt(1, qty);
                upd.setInt(2, id);
                upd.executeUpdate();

                // Show total cost
                double cost = qty * rs.getDouble("price");
                res.sendRedirect("orderSuccess.jsp?cost=" + cost);
            }

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
