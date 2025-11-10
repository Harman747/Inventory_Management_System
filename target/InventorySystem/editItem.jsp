<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
<title>Edit Item</title>

<style>
body {
    margin: 0;
    padding: 20px;
    background: #f4f7fc;
    font-family: Arial, sans-serif;
}

h2 {
    text-align: center;
    color: #1b3c87;
    margin-bottom: 25px;
}

/* Center Form Box */
form {
    max-width: 450px;
    margin: 0 auto 20px;
    padding: 25px;
    background: #ffffff;
    border-radius: 10px;
    box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
}

/* Input Fields */
input[type="text"],
input[type="number"] {
    width: 100%;
    padding: 12px;
    margin: 10px 0 18px;
    border-radius: 6px;
    border: 1px solid #bfc6d4;
    font-size: 15px;
    transition: 0.3s;
}

input[type="text"]:focus,
input[type="number"]:focus {
    border-color: #1b3c87;
    outline: none;
    box-shadow: 0 0 8px rgba(27, 60, 135, 0.3);
}

/* Button */
button {
    width: 100%;
    padding: 12px;
    background: #1b3c87;
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: #14306b;
}

/* Success & Error Messages */
p[style*="color:green"],
p[style*="color:red"] {
    text-align: center;
    font-size: 16px;
    margin-top: 10px;
}

/* Navigation Links */
.home-btn {
    color: #1b3c87;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
}

.home-btn:hover {
    text-decoration: underline;
}

p:last-child {
    text-align: center;
    margin-top: 30px;
}
</style>

</head>

<body style="font-family:Arial;padding:20px">
  <h2>Edit Item</h2>

  <!-- Search by ID -->
  <form action="FindItem" method="get" style="margin-bottom:16px">
    <input type="number" name="id" placeholder="Item ID" required>
    <button type="submit">Search</button>
  </form>

  <%-- If servlet found an item, show the edit form --%>
  <%
    String id     = request.getParameter("id");
    String name   = (String) request.getAttribute("name");
    java.math.BigDecimal price = (java.math.BigDecimal) request.getAttribute("price");
    Integer qty    = (Integer) request.getAttribute("quantity");
    if (name != null) {
  %>
    <form action="EditItem" method="post">
      <input type="hidden" name="id" value="<%= id %>">
      <input type="text"   name="name"     value="<%= name %>" required>
      <input type="number" step="0.01" name="price"    value="<%= price %>" required>
      <input type="number" name="quantity" value="<%= qty %>" required>
      <button type="submit">Save</button>
    </form>
    <p style="color:green"><%= request.getParameter("ok")!=null?"Item updated!":"" %></p>
  <%
    } else if (id != null) {
  %>
    <p style="color:red">No item found with ID <%= id %></p>
  <% } %>

  <p><a class="home-btn" href="employeeHome.jsp">Back</a> | <a class="home-btn" href="ViewItems">View All Items</a></p>
</body>
</html>
