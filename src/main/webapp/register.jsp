<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Register</title>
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
      padding: 20px;
      text-align: center;
    }

    .container {
      max-width: 500px;
      margin: 40px auto;
      background-color: white;
      padding: 30px;
      border-radius: 10px;
      box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    }

    h2 {
      text-align: center;
      color: #2e8b57;
      margin-bottom: 20px;
    }

    form {
      display: flex;
      flex-direction: column;
    }

    label {
      margin: 10px 0 5px;
      font-weight: bold;
    }

    input {
      padding: 10px;
      font-size: 16px;
      border: 1px solid #ccc;
      border-radius: 5px;
      width: 100%;
      box-sizing: border-box;
    }

    button {
      margin-top: 20px;
      padding: 12px;
      background-color: #2e8b57;
      color: white;
      font-size: 16px;
      border: none;
      border-radius: 5px;
      cursor: pointer;
    }

    button:hover {
      background-color: #276c47;
    }

    .links {
      text-align: center;
      margin-top: 20px;
    }

    .links a {
      text-decoration: none;
      color: #2e8b57;
      font-weight: bold;
    }

    .links a:hover {
      text-decoration: underline;
    }

  </style>
</head>
<body>

  <header>
    <h1>User Registration</h1>
	
  </header>

  <div class="container">
    <h2>Create Your Account</h2>
    <form action="register" method="post">
		<h2>${succmsg} </h2>
		<h2>${errmsg} </h2>
      <label for="username">Username:</label>
      <input type="text" id="username" name="userName" placeholder="Enter username" required />

      <label for="name">Name:</label>
      <input type="text" id="name" name="name" placeholder="Enter your full name" required />

      <label for="email">Email:</label>
      <input type="email" id="email" name="email" placeholder="Enter your email" required />

      <label for="password">Password:</label>
      <input type="password" id="password" name="password" placeholder="Create a password" required />

      <button type="submit" value"register">Register</button>
    </form>

    <div class="links">
      <p>Already registered? <a href="login">login </a></p>
      <a href="index">← Back to Welcome Page</a>
    </div>
  </div>

</body>
</html>
