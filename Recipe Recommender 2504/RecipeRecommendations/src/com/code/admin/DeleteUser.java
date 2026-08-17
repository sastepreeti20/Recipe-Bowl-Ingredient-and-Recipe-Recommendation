package com.code.admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.db.conn.ConnectionProvider;

@WebServlet("/DeleteUser")
public class DeleteUser extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String userId = request.getParameter("id");
        
        if (userId != null) {
            try {
                Connection con = ConnectionProvider.getConnection();
                // SQL to delete user permanently
                String sql = "DELETE FROM customer_details WHERE id = ?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, userId);
                
                int result = ps.executeUpdate();
                
                if (result > 0) {
                    // Redirect back to customer list with success message
                    response.sendRedirect("Customers.jsp?deleted=true");
                } else {
                    response.sendRedirect("Customers.jsp?error=delete_failed");
                }
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("Customers.jsp?error=" + e.getMessage());
            }
        } else {
            response.sendRedirect("Customers.jsp");
        }
    }
}