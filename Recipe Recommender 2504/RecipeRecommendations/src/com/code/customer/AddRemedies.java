package com.code.customer;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

import com.db.conn.ConnectionProvider;

@WebServlet("/AddRemedies")
public class AddRemedies extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	static Connection con;
	final String UPLOAD_DIRECTORY = "C:/Workspace/RecipeRecommendations/WebContent/Remedy/";
	static int i = 0;

	public void init(ServletConfig config) throws ServletException {
		try {
			con = ConnectionProvider.getConnection();
		} catch (Exception e) {
			System.out.println("Exception " + e);
		}
	}

	protected void doPost(HttpServletRequest request,
			HttpServletResponse response) throws ServletException, IOException {
		if (ServletFileUpload.isMultipartContent(request)) {
			try {
				List<FileItem> multiparts = new ServletFileUpload(
						new DiskFileItemFactory()).parseRequest(request);
				System.out.println("ABCD");
				String FileName = "";
				String FileExtention = "";
				long FileSize = 0;

				for (FileItem item1 : multiparts) {
					if (!item1.isFormField()) {

						System.out.println("4");
						String name = new File(item1.getName()).getName();
						item1.write(new File(UPLOAD_DIRECTORY + File.separator
								+ name));
						FileName = item1.getName();
						FileExtention = item1.getContentType();
						FileSize = item1.getSize();
					}
				}
				
				String remedy_name= "", category= "", ingredients= "", instructions= "",
						youtube = "", rtime = "", username = "";

				for (FileItem item : multiparts) {
					if ((item.getFieldName()).equals("category")) {
						category = (String) item.getString();
					}
				}
				
				for (FileItem item : multiparts) {
					if ((item.getFieldName()).equals("remedy_name")) {
						remedy_name = (String) item.getString();
					}
				}

				for (FileItem item : multiparts) {
					if ((item.getFieldName()).equals("ingredients")) {
						ingredients = (String) item.getString();
					}
				}
				for (FileItem item : multiparts) {
					if ((item.getFieldName()).equals("instructions")) {
						instructions = (String) item.getString();
					}
				}
				for (FileItem item : multiparts) {
					if ((item.getFieldName()).equals("youtube")) {
						youtube = (String) item.getString();
					}
				}
				
				for (FileItem item : multiparts) {
					if ((item.getFieldName()).equals("instructions")) {
						instructions = (String) item.getString();
					}
				}

				for (FileItem item : multiparts) {
					if ((item.getFieldName()).equals("rtime")) {
						rtime = (String) item.getString();
					}
				}
				
				for (FileItem item : multiparts) {
					if ((item.getFieldName()).equals("username")) {
						username = (String) item.getString();
					}
				}

				System.out.println("FileName " + FileName);
				System.out.println("File Extension " + FileExtention);
				System.out.println("File Size " + FileSize);

				DateFormat df = new SimpleDateFormat("dd/MM/yyyy");
				Date dateobj = new Date();
				String c_date = df.format(dateobj);
				System.out.println("C Date " + c_date);

				try {
					
					PreparedStatement ps1 = con.prepareStatement(
						    "INSERT INTO remedies (remedy_name, category, ingredients, instructions, youtube, username, image_url) " +
						    "VALUES (?, ?, ?, ?, ?, ?, ?)");

						// Setting values safely to prevent SQL injection
						ps1.setString(1, remedy_name);
						ps1.setString(2, category);
						ps1.setString(3, ingredients);
						ps1.setString(4, instructions);
						ps1.setString(5, youtube);
						ps1.setString(6, username);
						//ps1.setString(7, rtime);
						ps1.setString(7, FileName);

						//System.out.println("Query: " + ps1);
						int rs = ps1.executeUpdate();
				
						if (rs > 0) {
							System.out.println("Remedies Detail Add Successful ");
							response.sendRedirect("RemediesModule.jsp?upload");
						} else {
							System.out.println("Data Not Insert Something Wrong ");
							response.sendRedirect("AddRemedies.jsp?fail=upload");
						}
					} catch (Exception e) {
						System.out.println("Exception e" + e);
					}
				} catch (Exception ex) {
					System.out.println("Exception e" + ex);
				}
			} else {
				System.out.println("Condition False");
				response.sendRedirect("AddRemedies.jsp?fail=uplaod");
			}
		}
	}
