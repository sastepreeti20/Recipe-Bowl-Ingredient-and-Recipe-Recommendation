package com.code.customer;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.db.conn.ConnectionProvider;

@WebServlet("/Comment")
public class Comment extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	static Connection con;
	public void init(ServletConfig config) throws ServletException 
	{
		try 
		{
			con = ConnectionProvider.getConnection();
		} 
		catch (Exception e) 
		{
			System.out.println("Exception "+e);
		}
	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		
		String recipe= request.getParameter("recipe");
		System.out.println("Recipe Name Controller= "+recipe);
		String comment= request.getParameter("comment");
		String stars= request.getParameter("stars");
		
		HttpSession session=request.getSession();
		String name=session.getAttribute("name").toString();

		try 
		{
			PreparedStatement ps1 = con.prepareStatement("INSERT INTO `comment`(`comment`, `stars`, `name`,`recipe`) VALUES ('"+comment+"','"+stars+"','"+name+"','"+recipe+"')");
			int i=ps1.executeUpdate();
			if (i>0) 
			{
				System.out.println("Comment Done");
				response.sendRedirect("SuggestRecipe.jsp?Insert");

			}
			else 
			{
				System.out.println("Fail to add");
				response.sendRedirect("Comment.jsp?fail=done");
			}
		}
		catch (Exception e) 
		{
			System.out.println("Exc "+e);
		}
	}
}