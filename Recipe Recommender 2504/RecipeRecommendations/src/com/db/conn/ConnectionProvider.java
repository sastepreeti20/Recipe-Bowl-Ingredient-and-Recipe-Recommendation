package com.db.conn;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;

public class ConnectionProvider {

	static Connection con=null;
	public static String negative;
	public static String positive;
	public static String stopwordspath;

	public static Connection getConnection() 
	{

		try {
			Class.forName("com.mysql.jdbc.Driver");
			con = DriverManager.getConnection(
					"jdbc:mysql://localhost:3306/cooksmart", "root", "");
			return con;
		} catch (Exception e) {
			// TODO: handle exception
			System.out.println("Exception is " + e);

		}
		return con;
	}

	public static ResultSet selectOperation(String string) {
		// TODO Auto-generated method stub
		return null;
	}

}

