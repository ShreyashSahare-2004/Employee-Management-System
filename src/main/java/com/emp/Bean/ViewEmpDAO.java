package com.emp.Bean;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.emp.DAO.DBConnection;

public class ViewEmpDAO 
{
	public ArrayList<EmpBean> al = new ArrayList<EmpBean>();
	public ArrayList<EmpBean> retriveData()
	{
		try 
		{
			Connection	conn = DBConnection.getConn();
			PreparedStatement pstmt = conn.prepareStatement("select * from emp order by eid desc");
			ResultSet rs = pstmt.executeQuery();
			while(rs.next())
			{
				EmpBean eb = new EmpBean();
				eb.setEmpId(rs.getString(1));
				eb.setEmpFName(rs.getString(2));
				eb.setEmpLName(rs.getString(3));
				eb.setEmpSal(rs.getFloat(4));
				eb.setEmpAddress(rs.getString(5));
				
				al.add(eb);
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		
		}	
		
		return al;
	}
}
