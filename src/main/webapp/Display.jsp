<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Display</title>
<style>
    * {
        box-sizing: border-box;
    }

    body {
        margin: 0;
        padding: 20px;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        font-family: 'Segoe UI', Arial, sans-serif;
        background: linear-gradient(135deg, #74ebd5, #9face6);
        background-attachment: fixed;
    }

    .employee-box {
        width: 450px;
        max-width: 100%;
        padding: 35px;
        background: rgba(255, 255, 255, 0.92);
        border-radius: 20px;
        box-shadow: 0 12px 35px rgba(0, 0, 0, 0.2);
        backdrop-filter: blur(10px);
        animation: fadeIn 0.7s ease;
    }

    .employee-box h1 {
        text-align: center;
        color: #4a4e69;
        font-size: 30px;
        margin-bottom: 30px;
        padding-bottom: 18px;
        border-bottom: 2px solid #9face6;
        position: relative;
    }

    .employee-box h1::after {
        content: '';
        display: block;
        width: 75px;
        height: 4px;
        margin: 12px auto 0;
        background: linear-gradient(135deg, #6c63ff, #8e44ad);
        border-radius: 10px;
    }

    .employee-box h2 {
        font-size: 16px;
        color: #444;
        text-align: left;
        line-height: 2.5;
        font-weight: 500;
        margin-bottom: 25px;
    }

    .employee-box h2 span {
        color: #6c63ff;
        font-weight: 700;
        margin-left: 5px;
        background: #f1efff;
        padding: 5px 9px;
        border-radius: 6px;
    }

    .employee-box a {
        display: block;
        text-align: center;
        text-decoration: none;
        color: white;
        background: linear-gradient(135deg, #6c63ff, #8e44ad);
        padding: 13px 20px;
        margin-top: 15px;
        border-radius: 10px;
        font-size: 15px;
        font-weight: 600;
        letter-spacing: 0.4px;
        box-shadow: 0 5px 15px rgba(108, 99, 255, 0.2);
        transition: all 0.3s ease;
    }

    .employee-box a:hover {
        background: linear-gradient(135deg, #8e44ad, #6c63ff);
        transform: translateY(-3px);
        box-shadow: 0 8px 20px rgba(108, 99, 255, 0.35);
    }

    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(20px);
        }

        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    @media (max-width: 500px) {
        .employee-box {
            padding: 25px 20px;
        }

        .employee-box h1 {
            font-size: 25px;
        }

        .employee-box h2 {
            font-size: 14px;
        }
    }
</style>


</head>
<body>
	<div class="employee-box">

    <h1>Employee Details</h1>

    <%
        String id = request.getParameter("empId");
        String Fname = request.getParameter("empFName");
        String Lname = request.getParameter("empLName");
        float sal = Float.parseFloat(request.getParameter("empSal"));
        String add = request.getParameter("empAdd");
    %>

    <h2>
        Employee ID : <span><%= id %></span><br>
        First Name : <span><%= Fname %></span><br>
        Last Name : <span><%= Lname %></span><br>
        Salary : <span> <%= sal %></span><br>
        Address : <span><%= add %></span><br><br>
        
        <a href="emp.html">Add EMP Data</a><br>
		<a href="view">View EMP Details </a><br><br>
    </h2>

</div>


</body>
</html>