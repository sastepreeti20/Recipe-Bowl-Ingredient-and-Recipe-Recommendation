package com.code.customer;

import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/PeriodTracker")
public class PeriodTracker extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            String lastDateStr = request.getParameter("lastDate");
            int cycleLength = Integer.parseInt(request.getParameter("cycleLength"));
            int duration = Integer.parseInt(request.getParameter("duration"));

            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
            LocalDate lastDate = LocalDate.parse(lastDateStr, formatter);

            // Calculate next period
            LocalDate nextPeriod = lastDate.plusDays(cycleLength);
            
            // Ovulation usually around 14 days before next period
            LocalDate ovulationDay = nextPeriod.minusDays(14);

            // Fertile window: 5 days before ovulation + ovulation day
            LocalDate fertileStart = ovulationDay.minusDays(5);
            LocalDate fertileEnd = ovulationDay;

            // Display Results
            out.println("<!DOCTYPE html>");
            out.println("<html><head><title>Cycle Result</title>");
            out.println("<style>");
            out.println("body { "
                      + "font-family: Arial, sans-serif; "
                      + "background: url('https://images.pexels.com/photos/3768593/pexels-photo-3768593.jpeg') no-repeat center center fixed; "
                      + "background-size: cover; "
                      + "margin:0; padding:0; "
                      + "display:flex; justify-content:center; align-items:center; height:100vh;"
                      + "}");
            out.println(".result { width: 60%; max-width: 600px; background: rgba(255,255,255,0.9); "
                      + "padding: 30px; border-radius: 12px; "
                      + "box-shadow: 0px 4px 12px rgba(0,0,0,0.3); text-align: center; }");
            out.println("h2 { color:#d81b60; margin-bottom:20px; }");
            out.println("h3 { color:#880e4f; margin-top:25px; }");
            out.println("p { font-size: 16px; margin:8px 0; }");
            out.println("a { display:inline-block; margin-top:15px; padding:10px 15px; "
                      + "background:#d81b60; color:#fff; text-decoration:none; border-radius:6px; }");
            out.println("a:hover { background:#ad1457; }");
            out.println("</style></head><body>");
            
            out.println("<div class='result'>");
            out.println("<h2>Your Cycle Prediction</h2>");
            out.println("<p><b>Last Period Start:</b> " + lastDate + "</p>");
            out.println("<p><b>Next Period Start:</b> " + nextPeriod + "</p>");
            out.println("<p><b>Period Duration:</b> " + duration + " days</p>");
            out.println("<p><b>Ovulation Day:</b> " + ovulationDay + "</p>");
            out.println("<p><b>Fertile Window:</b> " + fertileStart + " to " + fertileEnd + "</p>");
            out.println("<h3>Note:</h3><p>This is an approximate calculation. For medical accuracy, please consult a doctor.</p>");
            out.println("<a href='PeriodTracker.jsp'>Track Again 🔙</a>");
            out.println("</div></body></html>");
            
        } catch (Exception e) {
            out.println("<h3 style='color:red; text-align:center; margin-top:50px;'>Error: Invalid input!</h3>");
        }
    }
}
