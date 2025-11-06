<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
  <title>Login - Inventory System</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="login-container">
  <h2>Inventory Login</h2>
  <form action="LoginServlet" method="post">
    <input type="text" name="username" placeholder="Enter Username" required>
    <input type="password" name="password" placeholder="Enter Password" required>
    <button type="submit">Login</button>
    <p class="error">
      <% if(request.getParameter("error") != null) { %>
        Invalid Username or Password!
      <% } %>
    </p>
  </form>
</div>
</body>
</html>
