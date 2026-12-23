package com.emp.DAO;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection 
{
	private static Connection conn=null;
	private DBConnection(){
		
	}
		static 
		{
			try
			{
				Class.forName(DbInfo.driver);
				conn = DriverManager.getConnection(DbInfo.DBurl,DbInfo.DBUser,DbInfo.DBPwd);
			
			}
			catch(Exception e)
			{
					e.printStackTrace();	
			}
	}
		public static Connection getConn()
		{
			return conn;
		}
}
