package com.code.customer;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.db.conn.ConnectionProvider;

/**
 * Servlet implementation class UpdateRecipe
 */
@WebServlet("/UpdateRecipe")
public class UpdateRecipe extends HttpServlet {
	private static final long serialVersionUID = 1L;
     
    public UpdateRecipe() {
        super();
        // TODO Auto-generated constructor stub
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        String name = request.getParameter("recipename");
        String cat = request.getParameter("category");
        String time = request.getParameter("rtime");
        
        try {
            Connection con = ConnectionProvider.getConnection();
            PreparedStatement ps = con.prepareStatement("UPDATE recipes SET recipename=?, category=?, rtime=? WHERE id=?");
            ps.setString(1, name);
            ps.setString(2, cat);
            ps.setString(3, time);
            ps.setString(4, id);
            ps.executeUpdate();
            response.sendRedirect("SuggestRecipe.jsp?updated"); // Change to your page name
        } catch (Exception e) { e.printStackTrace(); }
    }
}