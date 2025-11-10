<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.inventory.ViewItemsServlet.Item" %>
<html>
<head>
  <title>All Items</title>
  <style>
body {
    margin: 0;
    padding: 20px;
    background: #f4f7fc;
    font-family: Arial, sans-serif;
}

/* Header Section */
.top {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 18px;
}

h2 {
    color: #1b3c87;
    margin: 0;
}

/* Navigation Buttons */
.menu-btn, .home-btn {
    display: inline-block;
    padding: 8px 14px;
    background: #1b3c87;
    color: white;
    text-decoration: none;
    border-radius: 6px;
    font-size: 14px;
    font-weight: bold;
    margin-left: 6px;
    transition: 0.3s;
}

.menu-btn:hover, .home-btn:hover {
    background: #14306b;
}

/* Home link section */
.home-section {
    text-align: right;
    margin: 10px 0 18px;
}

/* Table */
table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
}

th {
    background: #1b3c87;
    color: white;
    padding: 12px;
    text-align: left;
    font-size: 15px;
}

td {
    padding: 10px;
    border-bottom: 1px solid #e6e6e6;
    font-size: 14px;
}

tr:hover {
    background: #f0f4ff;
}

/* No items row */
td[colspan] {
    text-align: center;
    font-weight: bold;
    color: #666;
}
</style>

</head>
<body>
<div class="top">
  <h2>Inventory Items</h2>
  <div>
    <a class="menu-btn" href="employeeHome.jsp">Employee Home</a>
    <a class="menu-btn" href="addItem.jsp">Add Item</a>
    <a class="menu-btn" href="editItem.jsp">Edit Item</a>
  </div>
</div>

<div class="home-section">
  <a class="home-btn" href="employeeHome.jsp">⟵ Go to Home Page</a>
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
