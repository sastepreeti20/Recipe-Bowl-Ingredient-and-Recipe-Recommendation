<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.net.URL" %>
<%@ page import="java.net.HttpURLConnection" %>
<%@ page import="java.io.BufferedReader" %>
<%@ page import="java.io.InputStreamReader" %>
<%@ page import="org.json.JSONObject" %>
<%@ page import="org.json.JSONArray" %>
<%@ page import="org.json.JSONException" %>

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
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f4f1e8; /* Soft beige background */
            color: #333;
            margin: 0;
            padding: 0;
        }

        /* Navbar */
        .navbar {
            background-color: #79a3b1 !important; /* Soft blue navbar */
        }

        .navbar-brand, .nav-link {
            color: #fff !important;
            font-weight: 500;
            transition: color 0.3s;
        }

        .navbar-brand:hover, .nav-link:hover {
            color: #d0e8a9 !important; /* Soft green on hover */
        }

        /* Carousel */
        #recipeCarousel {
            margin-top: 20px;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .carousel-item {
            height: 500px; /* Adjust as needed */
            position: relative;
        }

        .carousel-item img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .carousel-caption {
            background-color: rgba(0, 0, 0, 0.5);
            padding: 20px;
            border-radius: 10px;
        }

        /* Hand-drawn elements */
        .hand-drawn {
            font-family: 'Comic Sans MS', cursive;
            font-size: 1.2em;
            color: #6c5b7b; /* Plum color */
            text-shadow: 1px 1px 2px #d0e8a9; /* Light green shadow */
        }

        /* Recipe card */
        .recipe-card {
            background-color: #fff;
            border-radius: 15px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
            overflow: hidden;
            transition: transform 0.3s;
        }

        .recipe-card:hover {
            transform: translateY(-5px);
        }

        .recipe-img {
            width: 100%;
            height: 250px;
            object-fit: cover;
        }

        .recipe-info {
            padding: 20px;
        }

        /* Footer */
        footer {
            background-color: black !important; /* Dark green footer */
            color: #fff;
            text-align: center;
            padding: 30px 0;
            border-radius: 15px;
            margin-top: 20px;
        }
        
		.navbar {
		    background-color: black !important; /* Light background color */
		    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1); /* Subtle shadow */
		}
		
		.navbar-brand {
		    font-weight: bold;
		    color: #343a40; /* Dark text color */
		}
		
		.navbar-brand:hover {
		    color: #007bff; /* Primary color on hover */
		}
		
		.nav-link {
		    color: #495057; /* Slightly lighter text color */
		    padding: 0.75rem 1rem;
		    transition: color 0.3s ease;
		}
		
		.nav-link:hover {
		    color: #007bff; /* Primary color on hover */
		}
		
		.nav-item {
		    margin-right: 1rem; /* Spacing between items */
		}
		
		.nav-item:last-child {
		    margin-right: 0; /* Remove right margin from last item */
		}
		
		.active > .nav-link {
		    color: #007bff; /* Primary color for active link */
		    font-weight: bold;
		}

        body { font-family: sans-serif; }
        .meal-container { display: flex; flex-wrap: wrap; justify-content: space-around; }
        .meal-item { width: 300px; margin: 10px; border: 1px solid #ccc; padding: 10px; text-align: center; }
        .meal-img img { max-width: 100%; height: auto; }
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
                        <li class="nav-item active">
                            <a class="nav-link" href="CustomerHome.jsp">Home</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="Recipe.jsp">Recipes</a>
                        </li>
                        <!-- <li class="nav-item">
                            <a class="nav-link" href="UploadBookS.jsp">Share Your Recipe</a>
                        </li> -->
                        <li class="nav-item">
                            <a class="nav-link" href="UploadBookR.jsp">Add a Recipe</a>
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
        <div class="container py-5">
            <div class="text-center">
                <h1 class="display-4 fw-bold mb-4">
                    Welcome,
                    <span class="text-primary"><%= (session.getAttribute("name") != null) ? session.getAttribute("name").toString() : "Guest" %></span>
                    to CookSmart
                </h1>
                <hr class="w-20 mx-auto" style="border-top: 3px solid #007bff;">
                <!-- <p class="lead">
                    Explore a world of delicious recipes and culinary inspiration. Let's get cooking!
                </p> -->
            </div>
        </div>
        <section>
            <div class="container">
                <div id="recipeCarousel" class="carousel slide" data-bs-ride="carousel">
                    <div class="carousel-inner">
			        <h1 align="center">Recipe Details</h1>
					<div align="center">
			        <%
			        // Get meal ID from request parameter
			        String mealId = request.getParameter("mealId");
			
			        // Validate mealId
			        if (mealId == null || mealId.trim().isEmpty()) {
			            out.println("<p>Error: No Meal ID provided.</p>");
			            return;
			        }
			
			        // Construct API URL
			        String apiUrl = "https://www.themealdb.com/api/json/v1/1/lookup.php?i=" + mealId;
			
			        try {
			            // Make API request
			            URL url = new URL(apiUrl);
			            HttpURLConnection connection = (HttpURLConnection) url.openConnection();
			            connection.setRequestMethod("GET");
			
			            int responseCode = connection.getResponseCode();
			            if (responseCode == HttpURLConnection.HTTP_OK) {
			                BufferedReader reader = new BufferedReader(new InputStreamReader(connection.getInputStream()));
			                StringBuilder apiResponse = new StringBuilder(); // Renamed from 'response' to 'apiResponse'
			                String line;
			
			                while ((line = reader.readLine()) != null) {
			                    apiResponse.append(line);
			                }
			                reader.close();
			
			                // Print raw response for debugging
			                System.out.println("API Response: " + apiResponse.toString());
			
			                // Check if response is JSON
			                if (apiResponse.toString().trim().startsWith("{")) {
			                    JSONObject jsonResponse = new JSONObject(apiResponse.toString());
			
			                    if (jsonResponse.has("meals") && !jsonResponse.isNull("meals")) {
			                        JSONArray meals = jsonResponse.getJSONArray("meals");
			                        JSONObject meal = meals.getJSONObject(0);
			
			                        // Extract recipe details
			                        String mealName = meal.getString("strMeal");
			                        String category = meal.optString("strCategory", "Unknown");
			                        String area = meal.optString("strArea", "Unknown");
			                        String instructions = meal.optString("strInstructions", "No instructions available.");
			                        String imageUrl = meal.optString("strMealThumb", "");
			
			                        // Display meal details
			        %>
			                        <h2><b><u><%= mealName %></u></b></h2>
			                        
			                        <%-- <img src="<%= imageUrl %>" alt="Meal Image"> --%>
			
									<div class="container my-5">
								    <div class="row align-items-start">
								        <!-- Recipe Image (Left) -->
								        <div class="col-md-5">
								        	<h4><strong>Category:</strong> <%= category %></h4>
			                        		<h4><strong>Region:</strong> <%= area %></h4>
								            <img src="<%= imageUrl %>" alt="Meal Image" class="img-fluid rounded shadow">
								        </div>
								
								        <!-- Ingredients List (Right) -->
								        <div class="col-md-7">
								            <div class="ingredients-box p-4 shadow-sm">
								                <h3 class="text-primary">Ingredients</h3>
								                <ul class="list-group list-group-flush">
								                    <%
								                    for (int i = 1; i <= 20; i++) {
								                        String ingredient = meal.optString("strIngredient" + i, "").trim();
								                        String measure = meal.optString("strMeasure" + i, "").trim();
								                        if (!ingredient.isEmpty()) {
								                    %>
								                    <li class="list-group-item d-flex justify-content-between align-items-center">
								                        <%= ingredient %>
								                        <span class="badge bg-secondary rounded-pill"><%= measure %></span>
								                    </li>
								                    <%
								                        }
								                    }
								                    %>
								                </ul>
								            </div>
								        </div>
								    </div>
								</div>
									
			                        <%-- <div class="ingredients">
			                            <h3>Ingredients</h3>
			                            <ul>
			                                <%
			                                // Loop through ingredients
			                                for (int i = 1; i <= 20; i++) {
			                                    String ingredient = meal.optString("strIngredient" + i, "").trim();
			                                    String measure = meal.optString("strMeasure" + i, "").trim();
			                                    if (!ingredient.isEmpty()) {
			                                %>
			                                    <li><%= ingredient %> - <%= measure %></li>
			                                <%
			                                    }
			                                }
			                                %>
			                            </ul>
			                        </div> --%>
									
									<div class="container my-4">
								    <div class="instructions-box p-4 shadow-sm">
								        <h3 class="text-primary">Instructions</h3>
								        <ul class="list-group list-group-flush">
								            <%
								            // Split instructions into bullet points
								            String[] steps = instructions.split("\\r?\\n");
								            for (String step : steps) {
								                if (!step.trim().isEmpty()) { // Avoid empty lines
								            %>
								            <li class="list-group-item">
								                <i class="fas fa-check-circle text-success me-2"></i> <%= step.trim() %>
								            </li>
								            <%
								                }
								            }
								            %>
								        </ul>
								    </div>
								</div>
									
			                        <%-- <div class="instructions">
			                            <h3>Instructions</h3>
			                            <p align="justify"><%= instructions.replace("\n", "<br>") %></p>
			                        </div> --%>
			        <%
			                    } else {
			                        out.println("<p>Sorry, no recipe details found.</p>");
			                    }
			                } else {
			                    out.println("<p>Error: API did not return valid JSON.</p>");
			                }
			            } else {
			                out.println("<p>Error: HTTP response " + responseCode + "</p>");
			            }
			            connection.disconnect();
			
			        } catch (Exception e) {
			            e.printStackTrace();
			        %>
			            <p>An error occurred: <%= e.getMessage() %></p>
			        <%
			        }
			        %>
			    </div>
			  </div>
            </div>
           </div>
      </section>
      
		<br><br>
        <!-- Featured Recipes -->
        <section>
            <div class="container">
                <h2 class="hand-drawn text-center my-4">Featured Recipes</h2>
                <div class="row">
                    <!-- Recipe Card 1 -->
                    <div class="col-md-4">
                        <div class="recipe-card">
                            <img src="images/r1.png" class="recipe-img" alt="Recipe 1">
                            <div class="recipe-info">
                                <h5 class="hand-drawn">Spicy Chicken Curry</h5>
                                <p>A flavorful and spicy chicken curry with aromatic spices.</p>
                            </div>
                        </div>
                    </div>
                    <!-- Recipe Card 2 -->
                    <div class="col-md-4">
                        <div class="recipe-card">
                            <img src="images/r2.png" class="recipe-img" alt="Recipe 2">
                            <div class="recipe-info">
                                <h5 class="hand-drawn">Vegetarian Pasta Primavera</h5>
                                <p>A fresh and light pasta dish with seasonal vegetables.</p>
                            </div>
                        </div>
                    </div>
                    <!-- Recipe Card 3 -->
                    <div class="col-md-4">
                        <div class="recipe-card">
                            <img src="images/r3.png" class="recipe-img" alt="Recipe 3">
                            <div class="recipe-info">
                                <h5 class="hand-drawn">Chocolate Chip Cookies</h5>
                                <p>Classic homemade chocolate chip cookies, perfect for a treat.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Upload Section -->
        <section class="section-padding">
            <div class="container">
                <h2 class="hand-drawn text-center mb-4">Share Your Favorite Recipe</h2>
                <p class="text-center">Upload your recipe and share it with our community!</p>
                <div class="text-center">
                    <a href="UploadBookS.jsp" class="btn btn-primary">Upload Now</a>
                </div>
            </div>
        </section>
    </main>

    <!-- Footer -->
    <footer>
        <p class="text-white">© 2024-25 CookSmart - <span class="hand-drawn">Share the Love, Share the Recipes!</span></p>
    </footer>
	<style>
    .ingredients-box {
        background: #fff;
        border-left: 5px solid #007bff; /* Blue left border */
        border-radius: 10px;
    }
    .list-group-item {
        font-size: 1.1rem;
    }
    .instructions-box {
        background: #fff;
        border-left: 5px solid #007bff; /* Blue left border */
        border-radius: 10px;
    }
    .list-group-item {
        font-size: 1.1rem;
        text-align: justify;
    }
    .list-group-item i {
        font-size: 1.2rem;
    }
	</style>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
