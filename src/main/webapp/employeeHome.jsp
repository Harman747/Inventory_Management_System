<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
  <link rel="stylesheet" href="css/style.css">
  <style>
    .menu-box {
      background: rgba(255,255,255,0.25);
      padding: 40px;
      border-radius: 15px;
      backdrop-filter: blur(12px);
      box-shadow: 0 8px 25px rgba(0,0,0,0.2);
      width: 380px;
      text-align: center;
      animation: fadeIn 0.6s ease;
    }

    .menu-box h2 {
      color: #fff;
      margin-bottom: 25px;
      font-size: 26px;
    }

    .menu-btn {
      display: block;
      background: #6c2fff;
      color: white;
      padding: 12px;
      margin: 12px 0;
      text-decoration: none;
      border-radius: 8px;
      transition: 0.3s;
    }

    .menu-btn:hover {
      background: #4b14d1;
      transform: translateY(-2px);
    }

    /* ✅ Stylish Home Button Below menu box */
    .home-section {
      text-align: center;
      margin-top: 25px;
      animation: fadeIn 0.7s ease;
    }

    .home-btn {
      background: #00c6ff;
      padding: 12px 25px;
      border-radius: 10px;
      color: white;
      text-decoration: none;
      transition: 0.3s ease;
    }

    .home-btn:hover {
      background: #0099cc;
      transform: translateY(-2px);
    }

    @keyframes fadeIn {
      from {opacity: 0; transform: translateY(20px);}
      to {opacity: 1; transform: translateY(0);}
    }
  </style>
</head>

<body>
  <div class="menu-box">
    <h2>Employee Dashboard</h2>

    <a class="menu-btn" href="ViewItems">View All Items</a>
    <a class="menu-btn" href="addItem.jsp">Add New Item</a>
    <a class="menu-btn" href="editItem.jsp">Edit Existing Item</a>
    <a class="menu-btn" href="deleteItem.jsp">Remove Item</a>
    <a class="menu-btn" href="searchItem.jsp">Search Item by ID</a>

    <a class="menu-btn" style="background:#ff4d6d;" href="login.jsp">Logout</a>
  </div>

</body>
</html>
