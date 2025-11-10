<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String ok  = request.getParameter("ok");
    String err = request.getParameter("err");
%>

<html>
<head>
<title>Delete Item</title>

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
    margin: 0 auto;
    padding: 30px;
    background: #ffffff;
    border-radius: 10px;
    box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
}

/* ID Input */
input[type="number"] {
    width: 100%;
    padding: 12px;
    margin: 8px 0 15px;
    border-radius: 6px;
    border: 1px solid #bfc6d4;
    font-size: 15px;
    transition: 0.3s;
}

input[type="number"]:focus {
    border-color: #1b3c87;
    outline: none;
    box-shadow: 0 0 8px rgba(27, 60, 135, 0.3);
}

/* Buttons */
button {
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s;
}

/* Delete Button (Red) */
.btn-delete {
    background: #d93025;
    color: white;
}
.btn-delete:hover { background: #b1271d; }

/* Messages */
.msg {
    text-align: center;
    font-size: 16px;
    margin: 14px auto 0;
    max-width: 450px;
}
.msg.ok { color: #0f9d58; }   /* green */
.msg.err { color: #d93025; }  /* red */

/* Navigation Links */
.home-btn {
    color: #1b3c87;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
}

.home-btn:hover { text-decoration: underline; }

.nav {
    text-align: center;
    margin-top: 25px;
    font-size: 15px;
}
</style>

</head>

<body>

<h2>Delete Item</h2>

<form action="DeleteItem" method="post" onsubmit="return confirm('Are you sure you want to delete this item?');">
    <input type="number" name="id" placeholder="Enter Item ID" required>
    <button type="submit" class="btn-delete">Delete</button>
</form>

<% if (ok != null) { %>
    <p class="msg ok"><%= ok %></p>
<% } else if (err != null) { %>
    <p class="msg err"><%= err %></p>
<% } %>

<p class="nav">
    <a class="home-btn" href="employeeHome.jsp">Home</a> |
    <a class="home-btn" href="ViewItems">View Items</a> |
    <a class="home-btn" href="addItem.jsp">Add Item</a> |
    <a class="home-btn" href="editItem.jsp">Edit Item</a>
</p>

</body>
</html>
