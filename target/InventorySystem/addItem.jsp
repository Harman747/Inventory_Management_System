<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
<title>Add Item</title>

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

/* Inputs */
input[type="text"],
input[type="number"] {
    width: 100%;
    padding: 12px;
    margin: 8px 0 15px;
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

/* Links */
.home-btn {
    color: #1b3c87;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
}

.home-btn:hover {
    text-decoration: underline;
}

/* Success Message */
p[style*="color:green"] {
    text-align: center;
    font-size: 16px;
    margin-top: 15px;
}

/* Bottom Navigation */
p:last-child {
    text-align: center;
    margin-top: 25px;
    font-size: 15px;
}
</style>

</head>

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

  <p><a class="home-btn" href="employeeHome.jsp">Back</a> | <a class="home-btn" href="ViewItems">View All Items</a></p>
</body>
</html>
