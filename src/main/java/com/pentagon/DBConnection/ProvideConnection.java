package com.pentagon.DBConnection;

import java.sql.*;

public class ProvideConnection {
  
	public static Connection giveConnection(){
		String url="jdbc:mysql://localhost:3308/bank";
		String user="root";
		String password="sravani19";
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con=DriverManager.getConnection(url,user,password);
			return con;
		} 
		catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return null;
		
	}
}
