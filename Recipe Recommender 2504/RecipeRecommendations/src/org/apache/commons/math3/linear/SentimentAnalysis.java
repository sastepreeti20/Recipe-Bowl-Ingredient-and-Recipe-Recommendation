package org.apache.commons.math3.linear;

import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.TreeSet;

import com.db.conn.ConnectionProvider;

public class SentimentAnalysis 
{
	public String getStatus(String post)
	{

		String final_status="NotFind";
		//String post="I am Happy My Name is Raj";
		String lwr_post=post.toLowerCase();
		try
		{
			ArrayList<String> pos=new ArrayList<String>();
			ArrayList<String> neg=new ArrayList<String>();
			
			System.out.println("Post is "+lwr_post);
			String[] post_cnt=lwr_post.split(" ");
			TreeSet<String> content=new TreeSet<String>();
			for(String a:post_cnt)
			{
				content.add(a);
			}
			System.out.println(content.size());
			
			Iterator<String> itr=content.iterator();
			String prv_kword="Yes";
			for(String word:post_cnt)
			{
				ResultSet rs=ConnectionProvider.selectOperation("SELECT * FROM  positivewords");
				
				while(rs.next())
				{
					String keyword=rs.getString("words");
					
					word=word.toLowerCase();
					keyword=keyword.toLowerCase();
					if(keyword.equals(word))
					{		
						String word_type=rs.getString("word_type");
						if(word_type.equals("Positive"))
						{
							System.out.println("1 "+prv_kword.equals("no"));
							System.out.println("2 "+prv_kword.equals("not"));
							System.out.println("Status "+(prv_kword.equals("no") | prv_kword.equals("not")));
							
							if(prv_kword.equals("no") || prv_kword.equals("not"))
							{
								System.out.println("Sentence is Negative");
								neg.add("Negative");
							}
							else
							{
								pos.add("Positive");
								System.out.println("Prv word "+prv_kword+" Current Word "+keyword);
								System.out.println("Sentence is Positive");
							}
						}
						else
						{
							if(prv_kword.equals("no") || prv_kword.equals("not"))
							{
								pos.add("Positive");
								System.out.println("Sentence is Positive");
							}
								else
							{
								neg.add("Negative");
								System.out.println("Prv word "+prv_kword+" Current Word "+keyword);
								System.out.println("Sentence is Negative");
							}
						}
					}	
				}					
				prv_kword=word;
			}
			
			System.out.println("POS Size "+pos.size());
			System.out.println("Neg Size "+neg.size());
			
			if(pos.size()>neg.size())
			{
				final_status="Positive";
			}
			else if(pos.size()<neg.size())
			{
				final_status="Negative";
			}
			else if(pos.size()==0 && neg.size()==0)
			{
				final_status="NotFind";
			}
			else
			{
				final_status="NotFind";
			}	
		}
		catch(Exception ew)
		{
			
		}
		return final_status;
	}
	
	public static void main(String[] args) 
	{
		SentimentAnalysis ss=new SentimentAnalysis();
		String result=ss.getStatus("Nice Program");
		System.out.println("Result "+result);
	}
}

