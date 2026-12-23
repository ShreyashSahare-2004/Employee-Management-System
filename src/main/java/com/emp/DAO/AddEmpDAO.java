package com.emp.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.emp.Bean.EmpBean;

public class AddEmpDAO 
{
	public int insertData(EmpBean ed)
	{
		int rowCount=0;
		try 
		{
			Connection conn = DBConnection.getConn();
			PreparedStatement pstmt = conn.prepareStatement("insert into emp values(?,?,?,?,?)");
			pstmt.setString(1, ed.getEmpId());
			pstmt.setString(2, ed.getEmpFName());
			pstmt.setString(3, ed.getEmpLName());
			pstmt.setFloat(4, ed.getEmpSal());
			pstmt.setString(5, ed.getEmpAddress());
			
			 rowCount = pstmt.executeUpdate();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return rowCount;
	}
}
