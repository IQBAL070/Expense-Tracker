<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Expense Tracker - Welcome</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background-color: #f0f8f5;
      margin: 0;
      padding: 0;
    }

    header {
      background-color: #2e8b57;
      color: white;
      text-align: center;
      padding: 20px;
    }

    .container {
      max-width: 600px;
      margin: 50px auto;
      text-align: center;
      background-color: white;
      padding: 30px;
      border-radius: 10px;
      box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    }

    h1 {
      margin-bottom: 20px;
    }

    .nav-links a {
      display: block;
      margin: 15px 0;
      padding: 12px 20px;
      background-color: #2e8b57;
      color: white;
      text-decoration: none;
      border-radius: 5px;
      font-size: 18px;
    }

    .nav-links a:hover {
      background-color: #276c47;
    }

  </style>
</head>
<body>

  <header>
    <h1>Welcome to Expense Tracker</h1>
    <p>Manage your expenses easily</p>
	
  </header>

  <div class="container">
	<h2>${succmsg}</h2>
    <h2>Main Menu</h2>
    <div class="nav-links">
      <a href="addexp">Add Expense</a>
      <a href="updexp">Update Expense</a>
      <a href="explist">Expense List</a>
	  <a style="background-color : red" href="logout">Logout</a>
	  </div>

	  
  </div>

</body>
</html>
