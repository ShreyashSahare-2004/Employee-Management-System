<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>AddEmp</title>
<style>
    body {
        margin: 0;
        padding: 0;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #74ebd5, #9face6);
    }

    .employee-box {
        width: 400px;
        padding: 30px;
        background: white;
        border-radius: 15px;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
        text-align: center;
    }

    .employee-box h1 {
        color: #4a4e69;
        margin-bottom: 25px;
        border-bottom: 2px solid #9face6;
        padding-bottom: 15px;
    }

    .employee-box h2 {
        font-size: 18px;
        color: #333;
        text-align: left;
        line-height: 1.8;
    }

    .employee-box h2 span {
        color: #6c63ff;
        font-weight: bold;
    }
</style>
</head>
<body>
	<div class="employee-box">
		
				<h1>
				<%
				String data = (String)request.getAttribute("msg");
				out.println(data +"<br><br>");
				%>
				
				<a href="emp.html">Add EMP Data</a><br><br>
				<a href="view">View EMP Details </a><br><br>
				
				</h1>
				
		
	</div>
</body>
</html>