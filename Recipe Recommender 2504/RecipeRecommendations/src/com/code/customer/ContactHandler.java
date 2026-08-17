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

@WebServlet("/ContactHandler")
public class ContactHandler extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String message = request.getParameter("message");

        try {
            Connection con = ConnectionProvider.getConnection();
            PreparedStatement ps = con.prepareStatement("INSERT INTO contact_msgs (name, email, message) VALUES (?, ?, ?)");
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, message);
            
            int i = ps.executeUpdate();
            if (i > 0) {
                response.sendRedirect("ContactUs.jsp?success=true");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ContactUs.jsp?error=true");
        }
    }
}