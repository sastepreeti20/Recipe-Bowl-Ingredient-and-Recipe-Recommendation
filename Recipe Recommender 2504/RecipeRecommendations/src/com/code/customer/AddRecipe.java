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

@WebServlet("/AddRecipe")
public class AddRecipe extends HttpServlet {
	static Connection con;
	final String UPLOAD_DIRECTORY = "C:/Workspace/RecipeRecommendations/WebContent/products/";
	static int i = 0;

	public void init(ServletConfig config) throws ServletException {
		try {
			con = ConnectionProvider.getConnection();
		} catch (Exception e) {
			System.out.println("Exception " + e);
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!ServletFileUpload.isMultipartContent(request)) {
            return;
        }

        try {
            List<FileItem> multiparts = new ServletFileUpload(new DiskFileItemFactory()).parseRequest(request);
            
            String FileName = "";
            String recipename = "", ingredient1 = "", ingredient2 = "", ingredient3 = "", ingredient4 = "";
            String instructions = "", rtime = "", youtube = "", username = "", category = "", meal_types = "";

            // Loop 1: Extract all field values
            for (FileItem item : multiparts) {
                if (item.isFormField()) {
                    String fieldName = item.getFieldName();
                    String fieldValue = item.getString();

                    if (fieldName.equals("category")) category = fieldValue;
                    else if (fieldName.equals("meal_types")) meal_types = fieldValue;
                    else if (fieldName.equals("recipename")) recipename = fieldValue;
                    else if (fieldName.equals("ingredient1")) ingredient1 = fieldValue;
                    else if (fieldName.equals("ingredient2")) ingredient2 = fieldValue;
                    else if (fieldName.equals("ingredient3")) ingredient3 = fieldValue;
                    else if (fieldName.equals("ingredient4")) ingredient4 = fieldValue;
                    else if (fieldName.equals("instructions")) instructions = fieldValue;
                    else if (fieldName.equals("rtime")) rtime = fieldValue;
                    else if (fieldName.equals("youtube")) youtube = fieldValue;
                    else if (fieldName.equals("username")) username = fieldValue;
                } else {
                    FileName = new File(item.getName()).getName();
                    item.write(new File(UPLOAD_DIRECTORY + File.separator + FileName));
                }
            }

            // --- REAL-TIME NUTRITION CALCULATION ---
            double[] nutrition = estimateNutritionalValue(ingredient1, ingredient2, ingredient3, ingredient4);
            
            // Format to 2 decimal places as strings to ensure no NULLs go to DB
            String cal = String.valueOf(nutrition[0]);
            String pro = String.valueOf(nutrition[1]);
            String fat = String.valueOf(nutrition[2]);
            String carb = String.valueOf(nutrition[3]);
            
           // 1. Generate current date string
            java.text.DateFormat df = new java.text.SimpleDateFormat("dd/MM/yyyy");
            String currentDate = df.format(new java.util.Date());

            // DEBUG LOGS (Check your IDE console)
            System.out.println("Adding Recipe: " + recipename);
            System.out.println("Calculated Nutrition -> Calories: " + cal + ", Protein: " + pro + ", Fat: " + fat + ", Carbs: " + carb);

            // SQL INSERT (Ensure you have exactly 16 columns and 16 question marks)
            String sql = "INSERT INTO recipes (recipename, ingredient1, ingredient2, ingredient3, ingredient4, " +
                         "instructions, rtime, youtube, username, category, meal_types, file_name, " +
                         "calories, protein, fat, carbs, date_added) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, recipename);
            ps.setString(2, ingredient1);
            ps.setString(3, ingredient2);
            ps.setString(4, ingredient3);
            ps.setString(5, ingredient4);
            ps.setString(6, instructions);
            ps.setString(7, rtime);
            ps.setString(8, youtube);
            ps.setString(9, username);
            ps.setString(10, category);
            ps.setString(11, meal_types);
            ps.setString(12, FileName);
            ps.setString(13, cal); 
            ps.setString(14, pro);  
            ps.setString(15, fat);      
            ps.setString(16, carb); 
            ps.setString(17, currentDate);

            int status = ps.executeUpdate();
            if (status > 0) {
                response.sendRedirect("CustomerHome.jsp?upload=success");
            } else {
                response.sendRedirect("AddRecipe.jsp?fail=upload");
            }

        } catch (Exception ex) {
            System.out.println("Error: " + ex.getMessage());
            ex.printStackTrace();
            response.sendRedirect("AddRecipe.jsp?fail=error");
        }
    }

    private double[] estimateNutritionalValue(String... ingredients) {
		double cal = 0, pro = 0, fat = 0, carb = 0;

		for (String ing : ingredients) {
			if (ing == null || ing.isEmpty()) continue;
			String item = ing.toLowerCase();

			// --- VEGETABLES LOGIC ---
			if (item.contains("spinach") || item.contains("kale") || item.contains("lettuce") || item.contains("broccoli")) {
				cal += 25; pro += 2.5; fat += 0.3; carb += 3.5; // Leafy Greens
			} else if (item.contains("potato") || item.contains("corn") || item.contains("beetroot") || item.contains("carrot")) {
				cal += 80; pro += 2.0; fat += 0.1; carb += 18.0; // Starchy Veggies
			} else if (item.contains("tomato") || item.contains("cucumber") || item.contains("onion") || item.contains("capsicum")) {
				cal += 20; pro += 1.0; fat += 0.2; carb += 4.0; // Water-based Veggies
			}
			
			// --- FRUITS LOGIC ---
			else if (item.contains("banana") || item.contains("mango") || item.contains("grapes")) {
				cal += 95; pro += 1.1; fat += 0.3; carb += 23.0; // High Sugar Fruits
			} else if (item.contains("apple") || item.contains("pear") || item.contains("orange") || item.contains("kiwi")) {
				cal += 55; pro += 0.8; fat += 0.2; carb += 14.0; // Moderate Fruits
			} else if (item.contains("avocado") || item.contains("coconut")) {
				cal += 160; pro += 2.0; fat += 15.0; carb += 8.5; // Fatty Fruits
			}

			// --- PROTEINS & DAIRY ---
			else if (item.contains("chicken") || item.contains("meat") || item.contains("egg") || item.contains("fish")) {
				cal += 200; pro += 22.0; fat += 12.0; carb += 0.5;
			} else if (item.contains("milk") || item.contains("paneer") || item.contains("cheese") || item.contains("curd")) {
				cal += 110; pro += 8.0; fat += 7.0; carb += 4.5;
			}

			// --- GRAINS & OILS ---
			else if (item.contains("rice") || item.contains("wheat") || item.contains("flour") || item.contains("bread") || item.contains("pasta")) {
				cal += 180; pro += 4.0; fat += 1.0; carb += 40.0;
			} else if (item.contains("oil") || item.contains("butter") || item.contains("ghee")) {
				cal += 120; pro += 0.0; fat += 14.0; carb += 0.0;
			}
			
			// --- OTHERS (Spices/Water/etc) ---
			else {
				cal += 10; pro += 0.2; fat += 0.1; carb += 2.0;
			}
		}
		return new double[]{cal, pro, fat, carb};
	}
}