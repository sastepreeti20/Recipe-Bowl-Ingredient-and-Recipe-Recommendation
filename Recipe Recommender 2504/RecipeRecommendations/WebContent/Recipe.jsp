<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.apache.commons.lang.StringEscapeUtils" %>
<%@ page import="java.net.URL" %>
<%@ page import="java.net.HttpURLConnection" %>
<%@ page import="java.io.BufferedReader" %>
<%@ page import="java.io.InputStreamReader" %>
<%@ page import="org.json.JSONObject" %>
<%@ page import="org.json.JSONArray" %>
<%@ page import="org.json.JSONException" %>
<%@ page import="java.net.URLEncoder"%>
<%@page import="com.db.conn.ConnectionProvider"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><jsp:include page="projectTitle.jsp"></jsp:include></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- Custom Styles -->
    <style>
        body { font-family: 'Arial', sans-serif; background-color: #f4f1e8; color: #333; margin: 0; padding: 0; }
		.navbar { background-color: black !important; box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2); }
		.navbar-brand, .nav-link { color: #fff !important; font-weight: 600; transition: color 0.3s ease; padding: 0.75rem 1rem; }
		.navbar-brand:hover, .nav-link:hover { color: #d0e8a9 !important; }
		#recipeCarousel { margin-top: 20px; border-radius: 20px; overflow: hidden; box-shadow: 0 8px 16px rgba(0, 0, 0, 0.15); }
		.carousel-item { height: 500px; position: relative; }
		.carousel-item img { width: 100%; height: 100%; object-fit: cover; filter: brightness(0.9); }
		.carousel-caption { background-color: rgba(0, 0, 0, 0.6); padding: 25px; border-radius: 15px; backdrop-filter: blur(5px); }
		.hand-drawn { font-family: 'Comic Sans MS', cursive; font-size: 1.3em; color: white !important; text-shadow: 2px 2px 4px rgba(0,0,0,0.5); }
		.recipe-card { background-color: #fff; border-radius: 20px; box-shadow: 0 6px 12px rgba(0, 0, 0, 0.08); margin-bottom: 25px; overflow: hidden; transition: transform 0.4s ease; border: 1px solid #eee; }
		.recipe-card:hover { transform: translateY(-8px); box-shadow: 0 12px 20px rgba(0,0,0,0.15); }
		.recipe-img { width: 100%; height: 260px; object-fit: cover; }
		.recipe-info { padding: 20px; background: #fff; }
		footer { background-color: #1a1a1a !important; color: #fff !important; text-align: center; padding: 40px 0; border-radius: 25px 25px 0 0; margin-top: 30px; }
		.nav-item { margin-right: 0.5rem; }
		.nav-item:last-child { margin-right: 0; }
		.active > .nav-link { color: #d0e8a9 !important; border-bottom: 2px solid #d0e8a9; }
		.product-container { display: flex; flex-wrap: wrap; justify-content: center; padding: 30px; gap: 20px; }
		.product-card { width: 280px; background-color: #fff; border-radius: 18px; box-shadow: 0 4px 15px rgba(0, 0, 0, 0.06); overflow: hidden; transition: all 0.3s ease; border: 1px solid #f0f0f0; }
		.product-card:hover { transform: scale(1.03); border-color: #d0e8a9; }
		.product-image { width: 100%; height: 200px; object-fit: cover; }
		.product-details { padding: 18px; text-align: center; }
		.product-title { font-size: 1.2em; font-weight: 700; margin-bottom: 8px; color: #2c3e50; }
		.product-price { font-size: 1.1em; color: #27ae60; font-weight: bold; margin-bottom: 8px; }
		.product-description { font-size: 0.9em; color: #7f8c8d; line-height: 1.4; margin-bottom: 12px; }
		.product-actions a { display: block; padding: 10px; font-weight: 600; font-size: 0.95em; background-color: #2c3e50; color: #fff; border-radius: 12px; text-decoration: none; transition: 0.3s; }
		.product-actions a:hover { background-color: #27ae60; color: #fff; box-shadow: 0 4px 8px rgba(39,174,96,0.3); }
		.hand-drawn{ color:white !important; }
        body { font-family: sans-serif; }
        .meal-container { display: flex; flex-wrap: wrap; justify-content: space-around; }
        .meal-item { width: 300px; margin: 10px; border: 1px solid #ccc; padding: 10px; text-align: center; }
        .meal-img img { max-width: 100%; height: auto; }
        
        .input-group .btn-outline-success { border-radius: 0 12px 12px 0; border: 1px solid #eee; border-left: none; background: #f9f9f9; color: #27ae60; }
		.input-group .form-control { border-radius: 12px 0 0 12px !important; }
		.mic-active { color: #fff !important; background-color: #e74c3c !important; animation: pulse-red 1s infinite; }
		@keyframes pulse-red { 0% { box-shadow: 0 0 0 0 rgba(231, 76, 60, 0.7); } 70% { box-shadow: 0 0 0 10px rgba(231, 76, 60, 0); } 100% { box-shadow: 0 0 0 0 rgba(231, 76, 60, 0); } }
    	
    	.search-premium-card { background: #ffffff; border-radius: 30px; padding: 50px; box-shadow: 0 20px 60px rgba(0,0,0,0.08); border: 1px solid #f0f0f0; margin-bottom: 40px; position: relative; overflow: hidden; }
		.search-title { font-weight: 800; font-size: 2.5rem; color: #1a1a1a; text-align: center; margin-bottom: 10px; }
		.search-subtitle { text-align: center; color: #7f8c8d; font-size: 1rem; margin-bottom: 40px; font-weight: 500; }
		.custom-label { display: block; font-weight: 700; font-size: 0.85rem; color: #2d3436; margin-bottom: 10px; text-transform: uppercase; letter-spacing: 1px; }
		.input-group-custom { display: flex; align-items: center; background: #f8f9fa; border: 1px solid #e0e0e0; border-radius: 15px; padding: 5px 15px; transition: 0.3s; }
		.input-group-custom:focus-within { border-color: #27ae60; box-shadow: 0 0 15px rgba(39,174,96,0.1); background: #fff; }
		.form-control-premium { border: none !important; background: transparent !important; height: 50px; width: 100%; outline: none; font-weight: 500; color: #2d3436; }
		.mic-btn-custom { background: transparent; border: none; color: #27ae60; font-size: 1.2rem; cursor: pointer; transition: 0.3s; padding: 5px; }
		.mic-btn-custom:hover { transform: scale(1.2); color: #1e8449; }
		.form-select-premium { height: 62px; border-radius: 15px; border: 1px solid #e0e0e0; background-color: #f8f9fa; padding: 0 20px; font-weight: 500; width: 100%; cursor: pointer; outline: none; transition: 0.3s; }
		.form-select-premium:focus { border-color: #27ae60; background-color: #fff; }
		.btn-search-premium { background: #1a1a1a; color: #fff; height: 62px; width: 100%; border-radius: 15px; border: none; font-weight: 700; font-size: 1.1rem; transition: 0.4s; display: flex; align-items: center; justify-content: center; }
		.btn-search-premium:hover { background: #27ae60; transform: translateY(-3px); box-shadow: 0 10px 20px rgba(39, 174, 96, 0.3); }
		.mic-active { color: #fff !important; background-color: #e74c3c !important; border-radius: 50%; padding: 8px; animation: pulse-mic 1s infinite; }
		@keyframes pulse-mic { 0% { transform: scale(1); } 50% { transform: scale(1.1); } 100% { transform: scale(1); } }
    </style>
</head>
<body>
<%
    if(request.getParameter("Insert")!=null) {
        out.println("<script>alert('Feedback Added Successful...!')</script>");
    }
%>
    <header>
        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-dark">
            <div class="container">
                <a class="navbar-brand" href="CustomerHome.jsp">
                    <i class="fas fa-utensils me-2"></i> <span class="hand-drawn">CookSmart</span>
                </a>

                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <a class="nav-link" href="CustomerHome.jsp">Home</a>
                        </li>
                        <li class="nav-item active">
                            <a class="nav-link" href="Recipe.jsp">Recipes</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="SuggestRecipe.jsp">Available Recipes </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="AddRecipe.jsp">Add Your Recipe</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="index.jsp?logout">Logout</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>
    </header>

    <main>
        <div class="container py-3">
            <div class="text-center">
                <h1 class="display-4 fw-bold mb-4">
                    Welcome,
                    <span class="text-danger" style="font-style:italic !important"><%= (session.getAttribute("name") != null) ? session.getAttribute("name").toString() : "Guest" %></span>
                    to CookSmart
                </h1>
                <hr class="w-20 mx-auto" style="border-top: 3px solid #007bff;">
                <!-- <p class="lead">
                    Explore a world of delicious recipes and culinary inspiration. Let's get cooking!
                </p> -->
            </div>
        </div>
        <section>
            <!-- <div class="container">
                <div id="recipeCarousel" class="carousel slide" data-bs-ride="carousel"> -->
                    <div class="container mt-1">
				    <div class="search-premium-card">
				        <!-- Decorative Icon -->
				        <div class="text-center mb-3">
				            <i class="fas fa-search-location text-success" style="font-size: 2.5rem; opacity: 0.8;"></i>
				        </div>
				        
				        <h1 class="search-title">Advanced <span class="text-success">Recipe Search</span></h1>
				        <p class="search-subtitle">Discover the perfect meal using our intelligent ingredient-centric framework</p>
				        
				        <div class="search-form-wrapper">
				            <form action="Recipe.jsp" method="get">
				                <div class="row g-4 align-items-end">
				                    <!-- Input Section -->
				                    <div class="col-md-5">
				                        <label for="searchInput" class="custom-label"><i class="fas fa-carrot me-2"></i>What do you have?</label>
				                        <div class="input-group-custom">
				                            <input type="text" id="searchInput" class="form-control-premium" name="searchInput" placeholder="e.g. Paneer, Spinach..." required>
				                            <button type="button" class="mic-btn-custom" onclick="startVoiceSearch()" title="Voice Search">
				                                <i class="fas fa-microphone" id="mic-icon"></i>
				                            </button>
				                        </div>
				                    </div>
				                    
				                    <!-- Dropdown Section -->
				                    <div class="col-md-4">
				                        <label for="searchType" class="custom-label"><i class="fas fa-filter me-2"></i>Search Logic</label>
				                        <select name="searchType" id="searchType" class="form-select-premium">
				                            <option value="i">Search by Ingredient</option>
				                            <option value="s">Search by Meal Name</option>
				                        </select>
				                    </div>
				                    
				                    <!-- Button Section -->
				                    <div class="col-md-3">
				                        <button type="submit" class="btn-search-premium">
				                            <i class="fas fa-bolt me-2"></i>Find Recipes
				                        </button>
				                    </div>
				                </div>
				            </form>
				        </div>
				    </div>
				</div>

			    <%
			    String searchInputTxt = request.getParameter("searchInput");
			    String searchType = request.getParameter("searchType");

			    if (searchInputTxt != null && !searchInputTxt.trim().isEmpty() && searchType != null && !searchType.isEmpty()) {
			        searchInputTxt = searchInputTxt.trim();
			        String encodedInput = URLEncoder.encode(searchInputTxt, "UTF-8");

			        String apiUrl = null;
			        if ("s".equals(searchType)) {
			            apiUrl = "https://www.themealdb.com/api/json/v1/1/search.php?s=" + encodedInput;
			        } else if ("i".equals(searchType)) {
			            apiUrl = "https://www.themealdb.com/api/json/v1/1/filter.php?i=" + encodedInput;
			        }

				    //out.println("API URL: " + apiUrl + "<br>");
				
				    if (apiUrl != null) {
				        HttpURLConnection connection = null;
				        BufferedReader reader = null;
				        try {
				            URL url = new URL(apiUrl);
				            connection = (HttpURLConnection) url.openConnection();
				            connection.setRequestMethod("GET");
				
				            int responseCode = connection.getResponseCode();
				            if (responseCode == HttpURLConnection.HTTP_OK) {
				                StringBuilder response1 = new StringBuilder();
				                reader = new BufferedReader(new InputStreamReader(connection.getInputStream(), "UTF-8"));
				                String line;
				                while ((line = reader.readLine()) != null) {
				                    response1.append(line);
				                }
				
				                String responseString = response1.toString().trim(); // FIXED: Corrected variable name
				                if (!responseString.isEmpty()) {
				                    try {
				                        JSONObject jsonResponse = new JSONObject(responseString);
				
				                        if (jsonResponse.has("meals") && !jsonResponse.isNull("meals")) {
				                            JSONArray meals = jsonResponse.getJSONArray("meals");
				%>
				                            <div class="meal-container">
				                                <% for (int i = 0; i < meals.length(); i++) {
				                                    JSONObject meal = meals.getJSONObject(i);
				                                %>
				                                    <div class="meal-item rounded">
				                                        <div class="meal-img rounded">
				                                            <img src="<%= meal.getString("strMealThumb") %>" alt="food" class="rounded p-0 m-0">
				                                        </div>
				                                        <div class="meal-name">
				                                            <h3><%= meal.getString("strMeal") %></h3>
				                                            <a href="Recipe_details.jsp?mealId=<%= meal.getString("idMeal") %>" class="btn btn-dark">Get Recipe</a>
				                                        </div>
				                                    </div>
				                                <% } %>
				                            </div>
				<%
				                        } else {
				%>
				                            <p>Sorry, we didn't find any meals!</p>
				<%
				                        }
				                    } catch (JSONException e) {
				                        e.printStackTrace();
				%>
				                        <p>Sorry, there was an error processing the API response.</p>
				<%
				                    }
				                } else {
				%>
				                    <p>Sorry, the API returned an empty response.</p>
				<%
				                }
				            } else {
				%>
				                <p>HTTP Error: <%= responseCode %></p>
				<%
				            }
				        } catch (Exception e) {
				            e.printStackTrace();
				%>
				            <p>An error occurred: <%= e.getMessage() %></p>
				<%
				        }
				    }
				  } 
				%>
      	</section>

        <!-- Featured Recipes -->
       <%-- <section>
            <div class="container">
                <div id="recipeCarousel" class="carousel slide" data-bs-ride="carousel">
                    <div class="carousel-inner">

                    <h1 align="center" class="text-warning">Available Recipes...</h1>
					<div align="center">
				    
					<div class="product-container">
			            <%
			            	Connection con=ConnectionProvider.getConnection();
							PreparedStatement ps = con
									.prepareStatement("select * from recipes");
							ResultSet rs = ps.executeQuery();
							while (rs.next()) 
							{
								String file_name = rs.getString("file_name");
								String id = rs.getString("id");
			            %>
			            <div class="product-card">
			               <img src="products/<%=file_name%>" alt="<%=rs.getString("recipename")%>" class="product-image">
			                <div class="product-details">
			                	<h3 class="product-title"><%=rs.getString("recipename")%></h3>
			                    <h3 class="product-title"><%=rs.getString("category")%></h3>
			                    <p class="product-description">Time: <%=rs.getString("rtime")%>Min.</p>
			                    <br>
			                    <div class="product-actions">
			                        <a href="InDetailRecipe.jsp?recipe_id=<%= rs.getString("id")%>" class="btn btn-dark bg-dark mb-3">Show In Detail Recipe</a>
			                    </div>
			                </div>
			            </div>
			            <%
							}
			            %>
			        </div>
					
			    </div>
               </div>
            </div>
         </div>
      </section> --%>
    </main>

    <!-- Footer -->
    <footer>
        <p class="text-white ">© 2025-26 CookSmart - <span class="hand-drawn">Share the Love, Share the Recipes!</span></p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	<script>
		function startVoiceSearch() {
		    const inputField = document.getElementById('searchInput');
		    const typeField = document.getElementById('searchType');
		    const micBtn = document.querySelector('.btn-outline-success');
		    const micIcon = document.getElementById('mic-icon');
		
		    if (!('webkitSpeechRecognition' in window)) {
		        alert("Speech Recognition not supported in this browser. Please use Chrome.");
		        return;
		    }
		
		    const recognition = new webkitSpeechRecognition();
		    recognition.lang = 'en-US';
		    recognition.interimResults = false;
		
		    recognition.onstart = () => {
		        micBtn.classList.add('mic-active');
		        inputField.placeholder = "Listening...";
		    };
		
		    recognition.onresult = (event) => {
		        let transcript = event.results[0][0].transcript.toLowerCase();
		        
		        // --- NLP: Stopword Removal Logic ---
		        const stopWords = [
		            "i", "want", "recipe", "recipes", "show", "me", "find", 
		            "a", "of", "some", "the", "please", "can", "you", "for", 
		            "give", "how", "to", "make", "cook", "search", "looking", "delicious"
		        ];
		
		        // Clean punctuation and split to words
		        let words = transcript.replace(/[.,?!]/g, "").split(" ");
		        
		        // Filter words
		        let filtered = words.filter(word => !stopWords.includes(word));
		        
		        // Final keyword
		        let finalKeyword = filtered.join(" ").trim();
		
		        // Update UI
		        inputField.value = finalKeyword.charAt(0).toUpperCase() + finalKeyword.slice(1);
		        
		        // Smart Logic: If user said "Ingredient", switch dropdown
		        if(transcript.includes("ingredient")) {
		            typeField.value = "i";
		        } else if(transcript.includes("meal") || transcript.includes("dish")) {
		            typeField.value = "s";
		        }
		    };
		
		    recognition.onerror = () => { micBtn.classList.remove('mic-active'); };
		    recognition.onend = () => { 
		        micBtn.classList.remove('mic-active'); 
		        inputField.placeholder = "Type or use voice...";
		    };
		
		    recognition.start();
		}
		</script>
</body>
