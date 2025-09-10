<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Expense Tracker - Home</title>
  <style>
    body {
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: linear-gradient(135deg, #e0f7f1, #cce5dc);
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }

    .container {
      background-color: white;
      padding: 50px 40px;
      border-radius: 15px;
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
      text-align: center;
      max-width: 600px;
      width: 90%;
    }

    h1 {
      color: #2e8b57;
      margin-bottom: 15px;
      font-size: 32px;
    }

    p {
      font-size: 17px;
      color: #444;
      margin-bottom: 35px;
      line-height: 1.6;
    }

    .btn {
      display: inline-block;
      margin: 10px 20px;
      padding: 14px 28px;
      background: #2e8b57;
      color: white;
      text-decoration: none;
      border-radius: 8px;
      font-size: 16px;
      font-weight: bold;
      transition: background 0.3s ease, transform 0.2s ease;
    }

    .btn:hover {
      background: #276c47;
      transform: scale(1.05);
    }

    @media (max-width: 500px) {
      h1 {
        font-size: 24px;
      }
      p {
        font-size: 15px;
      }
      .btn {
        margin: 8px 10px;
        padding: 12px 20px;
        font-size: 15px;
      }
    }

  </style>
</head>
<body>

  <div class="container">
    <h1>Welcome to Expense Tracker</h1>
   <p>
  Easily track and manage your daily expenses with Expense Tracker. 
  Stay organized, monitor your spending, and take control of your finances — all in one simple app.
</p>


    <a href="login" class="btn">Login</a>
    <a href="register" class="btn">Register</a>
  </div>

</body>
</html>
