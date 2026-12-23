package com.emp.Servlets;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.emp.Bean.EmpBean;
import com.emp.Bean.ViewEmpDAO;
@WebServlet("/view")
public class ViewEmployeeServlet extends HttpServlet
{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse ros) throws ServletException,IOException 
	{
		ArrayList<EmpBean> al = new ViewEmpDAO().retriveData();
		req.setAttribute("list", al);
		req.getRequestDispatcher("ViewEmp.jsp").forward(req, ros);
	}
}
