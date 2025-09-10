<%@page import="com.expense.entity.Expense"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Add Expense</title>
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
      max-width: 600px;
      margin: 40px auto;
      background-color: white;
      padding: 30px;
      border-radius: 10px;
      box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    }

    h2 {
      color: #2e8b57;
      margin-bottom: 20px;
      text-align: center;
    }

    form {
      display: flex;
      flex-direction: column;
    }

    label {
      margin: 10px 0 5px;
      font-weight: bold;
    }

    input, textarea {
      padding: 10px;
      font-size: 16px;
      border: 1px solid #ccc;
      border-radius: 5px;
      width: 100%;
      box-sizing: border-box;
    }

    textarea {
      resize: vertical;
      height: 100px;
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

    .back-link {
      display: block;
      margin-top: 20px;
      text-align: center;
      text-decoration: none;
      color: #2e8b57;
      font-weight: bold;
    }

    .back-link:hover {
      text-decoration: underline;
    }

  </style>
</head>
<body>

  <header>
    <h1>Update Expense</h1>
  </header>

  <div class="container">
    <h2>Update Expense Details</h2>
    <form action="updexp" method="post">
		<h2>${succmsg}</h2>
		
		<label for="expenseId">Expense Id:</label>
		<input type="text" id="expenseId" name="eid" readonly="readonly" value="${exp.eid}" required />
		
      <label for="expenseName"> Expense Name:</label>
      <input type="text" id="expenseName" name="name" value="${exp.name}" required />

      <label for="money">Amount:</label>
      <input type="number" id="money" name="amount"value="${exp.amount}" required />

      <label for="desciption">Description:</label>
      <input id="description" name="desciption" value="${exp.desciption}"></input>

      <button type="submit">Upadte Expense</button>
    </form>

    <a class="back-link" href="welcome">← Back to Welcome Page</a>
  </div>

</body>
</html>
