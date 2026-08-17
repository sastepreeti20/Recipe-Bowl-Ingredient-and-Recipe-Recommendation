package com.code.admin;

import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.Part;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.sql.*;

import com.db.conn.ConnectionProvider;
import java.util.Arrays;

@WebServlet("/ProcessCSV")
@MultipartConfig(maxFileSize = 1024 * 1024 * 10) // 10MB max file size
public class ProcessCSV extends HttpServlet {

    //Database Configuration
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/cooksmart?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";  // Replace with your URL
    private static final String JDBC_USER = "root"; // Replace with your username
    private static final String JDBC_PASSWORD = ""; // Replace with your password
    private static final long serialVersionUID = 1L;

    public ProcessCSV() {
        super();
        // TODO Auto-generated constructor stub
    }

    // Helper function to extract integers from strings
    private int extractServings(String servingsString) {
        Pattern pattern = Pattern.compile("\\d+"); // Matches one or more digits
        Matcher matcher = pattern.matcher(servingsString);

        if (matcher.find()) {
            try {
                return Integer.parseInt(matcher.group());
            } catch (NumberFormatException e) {
                System.err.println("Could not parse Integer from: " + servingsString);
                return 0; // Default value if parsing fails
            }
        } else {
            System.err.println("No numbers found in: " + servingsString);
            return 0; // Default value if no numbers are found
        }
    }

    // Helper function to clean strings, and data
    private String cleanString(String input) {
        if (input == null) {
            return ""; // Or handle nulls as appropriate for your application
        }
        // Remove brackets and special symbols by setting up a new cleaner String
        String cleaner = input.replaceAll("[()\\[\\]{}<>]", "");
        // Remove semicolons and commas
        cleaner = cleaner.replace(";", ""); // Removes semicolons
        cleaner = cleaner.replace(",", ""); // Removes commas
        // Remove some other characters
        cleaner = cleaner.replace("\"", ""); //removes quotes
        cleaner = cleaner.replace("'", ""); //remove apostrophes

        //Removes possible SQL Injection Attempts
        cleaner = cleaner.replace("DROP TABLE", "");
        cleaner = cleaner.replace("DELETE TABLE", "");

        return cleaner.trim();
    }

	protected void doGet(HttpServletRequest request,
			HttpServletResponse response) throws ServletException, IOException {

    	System.out.println("Servlet started Processing");
		String inputFile = "C:\\recipes.csv";
		BufferedReader br = null;
		String line = "";

		int total = 0;
		int count = 0;
		try {

            //1. Initialized Connections and Statement

			Connection con=ConnectionProvider.getConnection();
			PreparedStatement ps1 = con.prepareStatement("truncate table recipes");
			System.out.println("Prepared truncate " + ps1);
			ps1.executeUpdate();

			br = new BufferedReader(new FileReader(inputFile));
			while ((line = br.readLine()) != null)
			{
                //2. Read in Records
				total++; //Increments the records
				System.out.println("READING RECORD NUMBER "+ total);
				String[] data = line.split(",");

                //3. Validate Data by Size
				if (data.length < 15) {
                    System.err.println("Skipping line due to insufficient data columns (required 15, found " + data.length + "): " + line);
                    continue;  // Skip to the next line
                }

                try {
                    //4. Retrieve Data from Record
                    String recipe_name = cleanString(data[1]); //String
                    String prep_time = cleanString(data[2]);   //String
                    String cook_time = cleanString(data[3]);  //String
                    String total_time = cleanString(data[4]);  //String
                    String servingsString = cleanString(data[5]);  //Raw string
                    String yield = cleanString(data[6]);       //String
                    String ingredients = cleanString(data[7]);  //String
                    String directions = cleanString(data[8]);   //String
                    String ratingString = cleanString(data[9]);    //String
                    String url = cleanString(data[10]);     //String
                    String cuisine_path = cleanString(data[11]);    //String
                    String nutrition = cleanString(data[12]);    //String
                    String timing = cleanString(data[13]);     //String
                    String img_src = cleanString(data[14]);       //String

                    //5. Prepared the next statement for transfer
                    PreparedStatement ps = con.prepareStatement("INSERT INTO recipes (recipe_name, prep_time, cook_time, total_time, servings, yield, ingredients, directions, rating, url, cuisine_path, nutrition, timing, img_src) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");

                    //6. Code for Parsing each of the data, to make sure there are no injection or issues.
                    int servings = extractServings(servingsString);
                    float rating = Float.parseFloat(ratingString);

                    //7. Setup PreparedStatement Set Strings and check
                    ps.setString(1, recipe_name);
                    ps.setString(2, prep_time);
                    ps.setString(3, cook_time);
                    ps.setString(4, total_time);
                    ps.setInt(5, servings);
                    ps.setString(6, yield);
                    ps.setString(7, ingredients);
                    ps.setString(8, directions);
                    ps.setFloat(9, rating);
                    ps.setString(10, url);
                    ps.setString(11, cuisine_path);
                    ps.setString(12, nutrition);
                    ps.setString(13, timing);
                    ps.setString(14, img_src);

					int i = ps.executeUpdate();
					count += i;

				} catch (SQLException e) {
	                System.err.println("Error processing data in Line "+total+" " + e.getMessage());
				} catch (NumberFormatException e) {
					System.err.println("Error processing data in Line "+total+" Could not be parsed to float/integer value" + e.getMessage());
				}

			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		System.out.println("Dataset Train Successfully");
		System.out.println("total record : " + total);
		response.sendRedirect("adminHome.jsp?ADD");
	}
	}