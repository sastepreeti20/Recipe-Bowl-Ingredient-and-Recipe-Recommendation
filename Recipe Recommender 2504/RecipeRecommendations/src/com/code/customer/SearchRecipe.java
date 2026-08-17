package com.code.customer;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.db.conn.ConnectionProvider;

@WebServlet("/SearchRecipe")
public class SearchRecipe extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String ingredientsInput = request.getParameter("ingredients").toLowerCase();
        //String[] inputIngredients = ingredientsInput.split(",");
        //String ingredientsInput = request.getParameter("ingredients");
        
        // Safety check for empty input
        if (ingredientsInput == null || ingredientsInput.trim().isEmpty()) {
            response.sendRedirect("CustomerHome.jsp");
            return;
        }

        String[] inputIngredients = ingredientsInput.toLowerCase().split(",");
        List<Map<String, String>> recommendedRecipes = new ArrayList<>();

        try {
            Connection con = ConnectionProvider.getConnection();

            // 1. Start the Base Query
            StringBuilder queryBuilder = new StringBuilder("SELECT * FROM recipes WHERE ");

            // 2. Build the dynamic OR conditions
            for (int i = 0; i < inputIngredients.length; i++) {
                if (i > 0) {
                    queryBuilder.append(" OR ");
                }
                queryBuilder.append("(LOWER(recipename) LIKE ? OR LOWER(ingredient1) LIKE ? OR LOWER(ingredient2) LIKE ? OR LOWER(ingredient3) LIKE ? OR LOWER(ingredient4) LIKE ?)");
            }

            // 3. ADD LIMIT 2 HERE (Notice the SPACE before LIMIT)
            queryBuilder.append(" ORDER BY RAND() LIMIT 2");

            // 4. Prepare the statement
            PreparedStatement ps = con.prepareStatement(queryBuilder.toString());

            // 5. Set the parameters
            int paramIndex = 1;
            for (String ingredient : inputIngredients) {
                String likePattern = "%" + ingredient.trim() + "%";
                ps.setString(paramIndex++, likePattern); // For recipename
                ps.setString(paramIndex++, likePattern); // For ingredient1
                ps.setString(paramIndex++, likePattern); // For ingredient2
                ps.setString(paramIndex++, likePattern); // For ingredient3
                ps.setString(paramIndex++, likePattern); // For ingredient4
            }

            ResultSet rs = ps.executeQuery();


            while (rs.next()) {
                Map<String, String> recipe = new HashMap<>();
                recipe.put("id", rs.getString("id"));
                recipe.put("ingredient1", rs.getString("ingredient1"));
                recipe.put("ingredient2", rs.getString("ingredient2"));
                recipe.put("ingredient3", rs.getString("ingredient3"));
                recipe.put("ingredient4", rs.getString("ingredient4"));
                recipe.put("instructions", rs.getString("instructions"));
                recipe.put("username", rs.getString("username"));
                recipe.put("youtube", rs.getString("youtube"));
                recipe.put("name", rs.getString("recipename"));
                recipe.put("category", rs.getString("category"));
                recipe.put("meal_types", rs.getString("meal_types"));
                recipe.put("image", rs.getString("file_name"));
                recipe.put("time", rs.getString("rtime"));
                
                // Nutritional values
                recipe.put("calories", rs.getString("calories") != null ? rs.getString("calories") : "0");
                recipe.put("protein", rs.getString("protein") != null ? rs.getString("protein") : "0");
                recipe.put("fat", rs.getString("fat") != null ? rs.getString("fat") : "0");
                recipe.put("carbs", rs.getString("carbs") != null ? rs.getString("carbs") : "0");

                //Neww.... 1. Get Numerical Values for Analysis
                String calStr = rs.getString("calories") != null ? rs.getString("calories") : "0";
                String proStr = rs.getString("protein") != null ? rs.getString("protein") : "0";
                String carbStr = rs.getString("carbs") != null ? rs.getString("carbs") : "0";
                
                double cal = Double.parseDouble(calStr);
                double pro = Double.parseDouble(proStr);
                double carb = Double.parseDouble(carbStr);

                // 2. AI Intelligence Logic: Categorization
                String calorieType = (cal < 200) ? "Low Calorie Food" : "High Calorie / Energy Food";
                
                String fitnessRecommendation = "";
                if (pro > 20) {
                    fitnessRecommendation = "Post-Workout Meal (High Repair)";
                } else if (carb > 40) {
                    fitnessRecommendation = "Best Pre-Workout Fuel (High Energy)";
                } else {
                    fitnessRecommendation = "Perfect Balanced Meal";
                }

                // 3. Add to Map
                recipe.put("calories", calStr);
                recipe.put("protein", proStr);
                recipe.put("fat", rs.getString("fat") != null ? rs.getString("fat") : "0");
                recipe.put("carbs", carbStr);
                recipe.put("calType", calorieType);
                recipe.put("fitRec", fitnessRecommendation);

                recommendedRecipes.add(recipe);
            }

            request.setAttribute("recipes", recommendedRecipes);
            request.getRequestDispatcher("SuggestNewRecipe.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}




/*package com.code.customer;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.db.conn.ConnectionProvider;

@WebServlet("/SearchRecipe")
public class SearchRecipe extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String ingredientsInput = request.getParameter("ingredient").toLowerCase();
        String[] ingredientsArray = ingredientsInput.split(",");

        List<Map<String, String>> recommendedRecipes = new ArrayList<>();

        try {
            Connection con = ConnectionProvider.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM recipes");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String recipeIngredients = rs.getString("ingredient1").toLowerCase();
                int matchCount = 0;

                for (String ingredient : ingredientsArray) {
                    if (recipeIngredients.contains(ingredient.trim())) {
                        matchCount++;
                    }
                }

                if (matchCount > 0) {
                    Map<String, String> recipe = new HashMap<>();
                    recipe.put("id", rs.getString("id"));
                    recipe.put("ingredient1", rs.getString("ingredient1"));
                    recipe.put("ingredient2", rs.getString("ingredient2"));
                    recipe.put("ingredient3", rs.getString("ingredient3"));
                    recipe.put("ingredient4", rs.getString("ingredient4"));
                    recipe.put("instructions", rs.getString("instructions"));
                    recipe.put("username", rs.getString("username"));
                    recipe.put("youtube", rs.getString("youtube"));
                    recipe.put("name", rs.getString("recipename"));
                    recipe.put("category", rs.getString("category"));
                    recipe.put("image", rs.getString("file_name"));
                    recipe.put("time", rs.getString("rtime"));
                    recommendedRecipes.add(recipe);
                }
            }

            request.setAttribute("recipes", recommendedRecipes);
            request.getRequestDispatcher("SuggestNewRecipe.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
*/