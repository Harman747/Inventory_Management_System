<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head><title>Edit Item</title></head>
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

  <p><a href="employeeHome.jsp">Back</a> | <a href="ViewItems">View All Items</a></p>
</body>
</html>
