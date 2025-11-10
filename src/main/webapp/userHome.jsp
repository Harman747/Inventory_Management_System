<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
<title>User Dashboard</title>

<style>
body {
    margin: 0;
    padding: 0;
    background: #f4f7fc;
    font-family: Arial, sans-serif;
}

/* Container Card */
.login-container {
    max-width: 400px;
    margin: 100px auto;
    padding: 35px;
    background: #ffffff;
    border-radius: 12px;
    box-shadow: 0px 6px 16px rgba(0,0,0,0.12);
    text-align: center;
}

h2 {
    margin-bottom: 25px;
    color: #1b3c87;
}

/* Button */
.menu-btn {
    display: inline-block;
    padding: 12px 18px;
    background: #1b3c87;
    color: white;
    text-decoration: none;
    border-radius: 6px;
    font-weight: bold;
    font-size: 15px;
    transition: 0.3s;
}

.menu-btn:hover {
    background: #14306b;
}
</style>

</head>

<body>
<div class="login-container">
  <h2>User Dashboard</h2>
  <a class="menu-btn" href="ViewItemsUser">View & Order Items</a>
  <a class="menu-btn" style="background:#ff4d6d;" href="login.jsp">Logout</a>
</div>
</body>
</html>
