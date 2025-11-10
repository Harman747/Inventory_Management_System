<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.inventory.ViewItemsUserServlet.Item" %>
<% String err = request.getParameter("err"); String ok = request.getParameter("ok"); %>
<% if (err != null) { %><div style="color:red;margin:10px 0;"><%=err%></div><% } %>
<% if (ok != null)  { %><div style="color:green;margin:10px 0;"><%=ok%></div><% } %>


<html>
<head>
  <title>Order Items</title>
  <style>
body {
    margin: 0;
    padding: 25px;
    background: #f4f7fc;
    font-family: Arial, sans-serif;
}

h2 {
    text-align: center;
    color: #1b3c87;
    margin-bottom: 25px;
}

/* Success / Error Message */
div[style*="color:red"], div[style*="color:green"] {
    text-align: center;
    font-size: 16px;
    margin-bottom: 12px;
    font-weight: bold;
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

/* Hover Effect */
tr:hover {
    background: #eef3ff;
}

/* Input Quantity */
input[type="number"] {
    width: 70px;
    padding: 6px;
    border-radius: 6px;
    border: 1px solid #bfc6d4;
    font-size: 14px;
    transition: 0.3s;
}

input[type="number"]:focus {
    border-color: #1b3c87;
    outline: none;
    box-shadow: 0 0 6px rgba(27, 60, 135, 0.3);
}

/* Buy Button */
button {
    padding: 8px 12px;
    background: #1b3c87;
    border: none;
    color: white;
    border-radius: 6px;
    cursor: pointer;
    font-size: 14px;
    transition: 0.3s;
}

button:hover {
    background: #14306b;
}

/* Back Button */
.home-btn {
    display: inline-block;
    margin-top: 25px;
    text-decoration: none;
    background: #1b3c87;
    color: white;
    padding: 8px 14px;
    border-radius: 6px;
    font-weight: bold;
    transition: 0.3s;
}

.home-btn:hover {
    background: #14306b;
}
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

<br><a class="home-btn" href="userHome.jsp">Home</a>
</body>
</html>
