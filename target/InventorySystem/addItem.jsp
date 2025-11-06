<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head><title>Add Item</title></head>
<body style="font-family:Arial;padding:20px">
  <h2>Add Item</h2>
  <form action="AddItem" method="post">
    <input type="text"     name="name"     placeholder="Item Name" required>
    <input type="number"   step="0.01" name="price"    placeholder="Price" required>
    <input type="number"   name="quantity" placeholder="Quantity" required>
    <button type="submit">Add</button>
  </form>

  <p style="color:green">
    <%= request.getParameter("ok") != null ? "Item added successfully!" : "" %>
  </p>

  <p><a href="employeeHome.jsp">Back</a> | <a href="ViewItems">View All Items</a></p>
</body>
</html>
