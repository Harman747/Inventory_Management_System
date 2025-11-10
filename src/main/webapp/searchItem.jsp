<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
<title>Search Item</title>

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

/* Form Box */
form {
    max-width: 450px;
    margin: 0 auto 20px;
    padding: 25px;
    background: #ffffff;
    border-radius: 10px;
    box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
}

/* Inputs */
input[type="number"] {
    width: 100%;
    padding: 12px;
    margin: 10px 0 18px;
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

/* Result Box */
p {
    text-align: center;
    font-size: 16px;
}

/* Error Message */
p[style*="color:red"] {
    margin-top: 10px;
    font-weight: bold;
}

/* Back Link */
.home-btn {
    color: #1b3c87;
    text-decoration: none;
    font-weight: bold;
    display: block;
    text-align: center;
    margin-top: 25px;
}

.home-btn:hover {
    text-decoration: underline;
}
</style>

</head>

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

<p><a class="home-btn" href="employeeHome.jsp">Home</a></p>
</body>
</html>
