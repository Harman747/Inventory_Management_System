<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head><title>Order Success</title></head>
<body>
<h2>Order Placed Successfully ✅</h2>
<p>Total Price: ₹<%= request.getParameter("cost") %></p>
<a href="ViewItemsUser">Order More</a><br><br>
<a href="userHome.jsp">Home</a>
</body>
</html>
