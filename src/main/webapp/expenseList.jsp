<%@page import="com.expense.entity.Expense"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Expense List</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #eef2f3;
            margin: 0;
            padding: 20px;
        }

        h1 {
            text-align: center;
            color: #2c3e50;
        }

        .container {
            max-width: 1000px;
            margin: auto;
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ccc;
        }

        th {
            background-color: #34495e;
            color: white;
        }

        .btn {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            color: white;
            cursor: not-allowed;
        }

        .btn-update {
            background-color: #3498db;
        }

        .btn-delete {
            background-color: #e74c3c;
        }

        .back-link {
            display: inline-block;
            margin-top: 30px;
            text-decoration: none;
            background-color: #2ecc71;
            color: white;
            padding: 10px 16px;
            border-radius: 5px;
        }

        .back-link:hover {
            background-color: #27ae60;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Expense Tracker</h1>

        <table>
            <thead>
                <tr>
                    <th>Expense Name</th>
                    <th>Amount</th>
                    <th>Description</th>
                    <th>Exp Added Date</th>
                    <th>Last Updated On Date</th>
                    <th>Update</th>
                    <th>Delete</th>
                </tr>
            </thead>
            <tbody>
				
			
				<% 
				List<Expense> expList = (List<Expense>) request.getAttribute("exps");
					for(Expense exp : expList) {
				%>
					<tr>
					  <td><%= exp.getName() %></td>
					  <td><%= exp.getAmount() %></td>
					  <td><%= exp.getDesciption() %></td>
					  
					  <td><%= exp.getCreatedDate() %></td>
					  <td><%= exp.getUpdatedDate() %></td>
					  <td><a href="updexp?eid=<%= exp.getEid()%>">update</a></td>
					  <td><a href="delexp?eid=<%= exp.getEid()%>">Delete</a></td>
		 			</tr>
						
							
					<%
						}
					%>
              
            </tbody>
        </table>

        <a href="welcome" class="back-link">← Back to Welcome Page</a>
    </div>
</body>
</html>
