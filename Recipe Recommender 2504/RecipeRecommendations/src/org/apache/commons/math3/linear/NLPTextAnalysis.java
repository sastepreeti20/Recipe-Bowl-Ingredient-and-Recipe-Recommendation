package org.apache.commons.math3.linear;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.db.conn.ConnectionProvider;

@WebServlet("/NLPTextAnalysis")
public class NLPTextAnalysis extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public NLPTextAnalysis() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			HttpSession session = request.getSession(false);
			  String userid=session.getAttribute("userid").toString();
			  String username=request.getParameter("Uname");
			  String commentdata=request.getParameter("comment");
			
			Connection con=ConnectionProvider.getConnection();
			
			PreparedStatement ps=con.prepareStatement("insert into textComment(User_ID,username,tweet_comment) values('"+userid+"','"+username+"','"+commentdata+"')");
			//System.out.println("PS Insert= "+ps);
			int result=ps.executeUpdate();
			
			if(result>0)
    		{
				PositiveFeedback(userid, username, commentdata);
				NegativeFeedback(userid, username, commentdata);
				
    		}
			PrintWriter out=response.getWriter();
			out.println("<script type=\"text/javascript\">");  
			out.println("alert('Comment Added successfully');");  
			out.println("</script>");
			
			response.sendRedirect("ShowComment.jsp?success");
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	
	public void PositiveFeedback(String id, String username, String commentdata)
	{
		
		String str=commentdata;
		System.out.println("Commentdata="+commentdata);
		
		String sentence[]=str.split(" ");
		
		String inputSearch[] = {"good", "best", "better", "high","fast", "awesome", "beautiful", "nice", "smart", "great", 
	    		"like","amazing", "more", "most", "wonderful","cool", "happy", "romantic", "aboud", "accessable","access",
	    		"accurate", "achieve", "adapt", "advantage", "aspire", "available", "award", "balanced", "better", "bless",
	    		"capable", "cheer", "cgeerful", "cool", "correct", "dedicate", "dedicated", "desire", "eager", "effective",
	    		"enjoy", "enjoyed", "exalt", "excallent", "excite", "excited", "faith", "faithful", "faithfully", "superb",
	    		"fantastic", "favorite", "fine", "freedom", "fresh", "fun", "genius", "great", "heaven", "impress","positive"};
		
		int flag=0;
		
		for(int i=0;i<inputSearch.length;i++)
		{
			for(String words:sentence)
			{
				words=words.replaceAll("[-+.^:,!]","");
				
				if(words.equals(inputSearch[i]))
				{
					//System.out.println("Found1");
					InsertData(id, username, commentdata, "positive");
					flag++;
				}
				
				if(flag!=0)
					break;		
			}
		}	
	}
	
	
	public void NegativeFeedback(String id, String username, String commentdata)
	{
		
		String str=commentdata;
		
		String sentence[]=str.split(" ");
		
		String inputSearch[] = {"medium", "low", "sad", "saddy", "sady", "unlucky", "unhappy",
				"difficult", "confused", "problamatic", "guilty", "boring", "slow", "dislike", 
				"worst", "disgust", "disgusting", "meaningless", "irritated", "angry", "disguisting",
				"fear", "dismood", "excited", "afraid", "tired", "jealous", "breakup", "sorry",
	    		"not", "less", "few", "fewer", "bad", "embrassed","kill","hate", "addict", "addicted",
	    		"suicide", "shock", "amused", "speechless", "missing", "frightened", "aweful", "hatred",
	    		"bug", "cheap", "cheat", "cheater", "confuse", "confused", "defect", "depress", "die", "dirt", 
	    		"dirty", "error", "expire", "Negative"};
		
		int flag=0;
		
		for(int i=0;i<inputSearch.length;i++)
		{
			for(String words:sentence)
			{
				words=words.replaceAll("[-+.^:,!]","");
				
				if(words.equals(inputSearch[i]))
				{
					//System.out.println("Found2");
					InsertData(id, username, commentdata, "negative");
					flag++;
				}
				
				if(flag!=0)
					break;			
			}
		}	
	}
	
	
	public void InsertData(String userid, String username, String commentdata, String status)
	{
		try 
		{
			Connection con=ConnectionProvider.getConnection();
			PreparedStatement ps=con.prepareStatement("insert into testingdata(User_ID,username,tweet_comment,sentiment_sts) values('"+userid+"','"+username+"','"+commentdata+"','"+status+"')");	
			ps.executeUpdate();
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
	}
}