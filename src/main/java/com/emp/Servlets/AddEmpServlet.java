package com.emp.Servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.emp.Bean.EmpBean;
import com.emp.DAO.AddEmpDAO;

@WebServlet("/aes")
public class AddEmpServlet extends HttpServlet
{
	@Override
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException
	{
		EmpBean bean = new EmpBean();
		bean.setEmpId(req.getParameter("empId"));
		bean.setEmpFName(req.getParameter("empFName"));
		bean.setEmpLName(req.getParameter("empLName"));
		bean.setEmpSal(Integer.parseInt(req.getParameter("empSal")));
		bean.setEmpAddress(req.getParameter("empAdd"));
		
		int rowCount = new AddEmpDAO().insertData(bean);
		if(rowCount == 0)
		{
			throw new RuntimeException("Oops! Something Went Wrong"); 
		}
		else
		{
			req.setAttribute("msg","Data is Successfully Inserted Into DataBase");
			req.getRequestDispatcher("Display.jsp").forward(req, res);
//			req.getRequestDispatcher("AddEmp.jsp").forward(req, res);
		}
	}
}
