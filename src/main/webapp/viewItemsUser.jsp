<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.inventory.ViewItemsUserServlet.Item" %>
<% String err = request.getParameter("err"); String ok = request.getParameter("ok"); %>
<% if (err != null) { %><div style="color:red;margin:10px 0;"><%=err%></div><% } %>
<% if (ok != null)  { %><div style="color:green;margin:10px 0;"><%=ok%></div><% } %>


<html>
<head>
  <title>Order Items</title>
  <style>
    body { font-family: Arial; padding: 25px; }
    table { width: 100%; border-collapse: collapse; }
    th, td { padding: 10px; border: 1px solid #ccc; }
    button { padding: 8px 12px; background:#6c2fff; border:none; color:white; border-radius:5px; cursor:pointer; }
  </style>
</head>
<body>
<h2>Order Items</h2>

<table>
<tr><th>ID</th><th>Name</th><th>Price</th><th>Quantity Left</th><th>Order</th></tr>
<%
  List<Item> items = (List<Item>)request.getAttribute("items");
  for(Item it : items){
%>
<tr>
  <form action="Order" method="post">
    <td><%= it.id %><input type="hidden" name="id" value="<%= it.id %>"></td>
    <td><%= it.name %></td>
    <td><%= it.price %></td>
    <td><%= it.quantity %></td>
    <td><input type="number" name="qty" min="1" max="<%= it.quantity %>" required></td>
    <td><button type="submit">Buy</button></td>
  </form>
</tr>

<% } %>
</table>

<br><a href="userHome.jsp">Back</a>
</body>
</html>
