<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head><title>Search Item</title></head>
<body style="font-family:Arial;padding:20px">
<h2>Search Item by ID</h2>
<form action="SearchItem" method="get" style="margin-bottom:16px">
  <input type="number" name="id" placeholder="Item ID" required>
  <button type="submit">Search</button>
</form>

<% String found = (String)request.getAttribute("found"); %>
<% if ("yes".equals(found)) { %>
  <p><b>ID:</b> <%=request.getAttribute("id")%></p>
  <p><b>Name:</b> <%=request.getAttribute("name")%></p>
  <p><b>Price:</b> <%=request.getAttribute("price")%></p>
  <p><b>Quantity:</b> <%=request.getAttribute("quantity")%></p>
<% } else if ("no".equals(found)) { %>
  <p style="color:red">No item found.</p>
<% } %>

<p><a href="employeeHome.jsp">Back</a></p>
</body>
</html>
