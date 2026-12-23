<%@page import="java.util.Iterator"%>
<%@page import="com.emp.Bean.EmpBean"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>View_Table</title>

<style>
    * {
        box-sizing: border-box;
    }

    body {
        margin: 0;
        padding: 30px 15px;
        min-height: 100vh;
        font-family: 'Segoe UI', Arial, sans-serif;
        background: linear-gradient(135deg, #74ebd5, #9face6);
        background-attachment: fixed;
    }

    div {
        padding: 20px;
    }

    h1 {
        text-align: center;
        color: #4a4e69;
        font-size: 34px;
        font-weight: 700;
        letter-spacing: 1px;
        margin-bottom: 35px;
        padding-bottom: 18px;
        border-bottom: 3px solid #9face6;
        position: relative;
    }

    h1::after {
        content: '';
        display: block;
        width: 80px;
        height: 4px;
        background: linear-gradient(135deg, #6c63ff, #8e44ad);
        margin: 12px auto 0;
        border-radius: 10px;
    }

    a {
        display: inline-block;
        text-decoration: none;
        color: white;
        background: linear-gradient(135deg, #6c63ff, #8e44ad);
        padding: 13px 28px;
        margin: 12px;
        border-radius: 10px;
        font-size: 15px;
        font-weight: 600;
        letter-spacing: 0.5px;
        box-shadow: 0 4px 12px rgba(108, 99, 255, 0.25);
        transition: all 0.3s ease;
    }

    a:hover {
        background: linear-gradient(135deg, #8e44ad, #6c63ff);
        transform: translateY(-4px);
        box-shadow: 0 8px 20px rgba(108, 99, 255, 0.4);
    }

    table {
        width: 95%;
        margin: 35px auto;
        border-collapse: separate;
        border-spacing: 0;
        background: rgba(255, 255, 255, 0.95);
        border-radius: 15px;
        overflow: hidden;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.18);
        animation: fadeIn 0.7s ease;
    }

    th {
        background: linear-gradient(135deg, #6c63ff, #8e44ad);
        color: white;
        padding: 18px 15px;
        font-size: 15px;
        font-weight: 600;
        letter-spacing: 0.5px;
        text-transform: uppercase;
    }

    td {
        padding: 16px 12px;
        text-align: center;
        color: #444;
        font-size: 15px;
        border-bottom: 1px solid #eee;
        transition: all 0.2s ease;
    }

    tr:nth-child(even) {
        background-color: #f4f3ff;
    }

    tr:nth-child(odd) {
        background-color: #ffffff;
    }

    tr:hover td {
        background-color: #e8e5ff;
        color: #4a4e69;
    }

    tr:last-child td {
        border-bottom: none;
    }

    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(15px);
        }

        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    @media (max-width: 768px) {
        table {
            width: 100%;
            font-size: 13px;
        }

        th, td {
            padding: 10px 6px;
        }

        h1 {
            font-size: 26px;
        }

        body {
            padding: 15px 5px;
        }
    }
</style>



</head>
<body>
	<div>
		<center>
		<h1>
			<%			
				ArrayList<EmpBean> al = (ArrayList<EmpBean>) request.getAttribute("list");
				if(al.size() ==0 )
				{
					out.println("OOPs! Something Went Wrong ");
				}
				else
				{
					Iterator<EmpBean> i = al.iterator();
					while(i.hasNext())
					{
						EmpBean eb = i.next();
						out.println(eb.getEmpId()+" "+eb.getEmpFName()+" "+eb.getEmpLName()+" "+eb.getEmpSal()+" "+eb.getEmpAddress()+"<br><br>");
					}
				}		
			
			%>
		</h1>
		
	</div>
<jsp:include page="index.html" />
</body>
</html>