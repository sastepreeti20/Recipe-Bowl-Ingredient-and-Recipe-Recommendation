package com.code.customer;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/BMICalculator")
public class BMICalculator extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            double weight = Double.parseDouble(request.getParameter("weight")); // kg
            double heightCm = Double.parseDouble(request.getParameter("height")); // cm
            int age = Integer.parseInt(request.getParameter("age")); // age in years

            double heightM = heightCm / 100; // convert to meters

            // BMI formula
            double bmi = weight / (heightM * heightM);

            // Category check with recommendations
            String category;
            String recommendation = ""; // new variable for yoga/diet plan

            if (age < 18) {
                category = "BMI interpretation for children/teens should be percentile-based (not absolute).";
                recommendation = "Consult a pediatrician for a healthy growth and diet plan.";
            } else if (age >= 18 && age <= 64) {
                if (bmi < 18.5) {
                    category = "Underweight";
                    recommendation = "Yoga: Surya Namaskar, Bhujangasana, Vajrasana<br> Diet: High-protein foods (eggs, milk, pulses), nuts, healthy carbs (rice, potatoes).";
                } else if (bmi < 24.9) {
                    category = "Normal Weight";
                    recommendation = "Yoga: Maintain with Surya Namaskar, Pranayama<br> Diet: Balanced diet with fruits, vegetables, whole grains, and lean protein.";
                } else if (bmi < 29.9) {
                    category = "Overweight";
                    recommendation = " Yoga: Kapalabhati, Trikonasana, Ardha Matsyendrasana<br> Diet: Reduce oily/junk food, eat more salads, whole grains, and drink plenty of water.";
                } else {
                    category = "Obese";
                    recommendation = "Yoga: Daily walking + Yoga like Kapalabhati, Dhanurasana, Bhujangasana<br> Diet: Strict low-calorie diet, avoid sugar & fried foods, focus on vegetables & lean protein.";
                }
            } else {
                // 65+ may have slightly different cut-offs
                if (bmi < 22) {
                    category = "Underweight (Elderly)";
                    recommendation = "Yoga: Gentle yoga, breathing exercises<br> Diet: Easy-to-digest protein foods, soups, fruits.";
                } else if (bmi < 27) {
                    category = "Normal Weight (Elderly)";
                    recommendation = "Yoga: Light yoga, daily walks<br> Diet: Balanced diet with more fiber, calcium, and hydration.";
                } else {
                    category = "Overweight/Obese (Elderly)";
                    recommendation = "Yoga: Light stretching, breathing practices<br> Diet: Small frequent meals, low salt & low sugar, more vegetables.";
                }
            }

            // Show Result
            out.println("<!DOCTYPE html>");
            out.println("<html><head><title>BMI Result</title>");
            out.println("<style>");
            out.println("body {");
            out.println("   font-family: Arial;");
            out.println("   background: url('https://images.pexels.com/photos/416717/pexels-photo-416717.jpeg') no-repeat center center fixed;");
            out.println("   background-size: cover;");
            out.println("   margin: 0;");
            out.println("   padding: 0;");
            out.println("}");
            out.println(".result {");
            out.println("   width: 50%;");
            out.println("   margin: 60px auto;");
            out.println("   background: rgba(255, 255, 255, 0.95);");
            out.println("   padding: 30px;");
            out.println("   border-radius: 12px;");
            out.println("   box-shadow: 0px 4px 12px rgba(0,0,0,0.25);");
            out.println("   text-align: center;");
            out.println("}");
            out.println("h2 {color:#33691e;}");
            out.println(".rec {margin-top:20px; padding:15px; background:#f1f8e9; border-left:5px solid #4caf50; text-align:left;}");
            out.println("a {display:inline-block; margin-top:15px; text-decoration:none; color:#fff; background:#4caf50; padding:10px 15px; border-radius:6px;}");
            out.println("a:hover {background:#2e7d32;}");
            out.println("</style></head><body>");
            out.println("<div class='result'>");
            out.println("<h2>Your BMI Result</h2>");
            out.println("<p><b>Weight:</b> " + weight + " kg</p>");
            out.println("<p><b>Height:</b> " + heightCm + " cm</p>");
            out.println("<p><b>Age:</b> " + age + " years</p>");
            out.println("<p><b>Your BMI:</b> " + String.format("%.2f", bmi) + "</p>");
            out.println("<h3>Status: " + category + "</h3>");
            out.println("<div class='rec'><h4>Recommended Plan:</h4><p>" + recommendation + "</p></div>");
            out.println("<a href='FitnessModule.jsp'>Calculate Again 🔙 </a>");
            out.println("</div></body></html>");

        } catch (Exception e) {
            out.println("<h3 style='color:red;'>Error: Invalid input!</h3>");
        }
    }
}
