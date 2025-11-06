<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.inventory.ViewItemsServlet.Item" %>
<html>
<head>
  <title>All Items</title>
  <style>
    body { font-family: Arial, sans-serif; padding: 20px; }
    table { width: 100%; border-collapse: collapse; margin-top: 10px; }
    th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
    th { background: #f2f2f2; }
    .top { display:flex; justify-content: space-between; align-items:center; }
    a.btn { background:#6c2fff; color:#fff; padding:8px 12px; border-radius:8px; text-decoration:none; }
  </style>
</head>
<body>
<div class="top">
  <h2>Inventory Items</h2>
  <div>
    <a class="btn" href="employeeHome.jsp">Employee Home</a>
    <a class="btn" href="addItem.jsp">Add Item</a>
    <a class="btn" href="editItem.jsp">Edit Item</a>
  </div>
</div>

<table>
  <tr><th>ID</th><th>Name</th><th>Price</th><th>Quantity</th></tr>
  <%
    List<Item> items = (List<Item>) request.getAttribute("items");
    if (items != null && !items.isEmpty()) {
      for (Item it : items) {
  %>
    <tr>
      <td><%= it.id %></td>
      <td><%= it.name %></td>
      <td><%= it.price %></td>
      <td><%= it.quantity %></td>
    </tr>
  <%  } } else { %>
    <tr><td colspan="4">No items found.</td></tr>
  <% } %>
</table>
</body>
</html>
