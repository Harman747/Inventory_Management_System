package com.inventory;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.ServletException;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/DeleteItem")
public class DeleteItemServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");

        try {
            int id = Integer.parseInt(idStr);

            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("DELETE FROM items WHERE id = ?");
            ps.setInt(1, id);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("deleteItem.jsp?ok=Item+deleted+successfully!");
            } else {
                response.sendRedirect("deleteItem.jsp?err=Item+not+found!");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("deleteItem.jsp?err=Error+while+deleting!");
        }
    }
}
