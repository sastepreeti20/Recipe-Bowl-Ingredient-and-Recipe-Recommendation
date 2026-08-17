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
            background-color:black !important; /* Dark green footer */
            color: white;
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
		.product-container {
		    display: flex;
		    flex-wrap: wrap;
		    justify-content: center; /* Center the products horizontally */
		    padding: 20px;
		}
		.product-card {
		    width: 300px; /* Adjust as needed */
		    margin: 10px;
		    background-color: #fff;
		    border-radius: 8px;
		    box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
		    overflow: hidden;
		    transition: transform 0.2s;
		}
		.product-card:hover {
		    transform: translateY(-5px);
		}
		.product-image {
		    width: 100%;
		    height: 200px; /* Adjust as needed */
		    object-fit: cover;
		    border-bottom: 1px solid #eee;
		}
		.product-details {
		    padding: 1px;
		    text-align: center;
		}
		.product-title {
		    font-size: 1.1em; /* Slightly smaller title */
		    margin-bottom: 5px; /* Reduced margin */
		    color: #333;
		}
		.product-price {
		    font-size: 1.0em; /* Slightly smaller price */
		    color: #007bff;
		    margin-bottom: 5px; /* Reduced margin */
		}
		.product-description {
		    font-size: 0.9em; /* Smaller description text */
		    color: #777;
		    line-height: 1.3; /* Slightly tighter line height */
		    margin-bottom: 8px; /* Reduced margin */
		}
		.product-actions a {
		    display: inline-block;
		    padding: 8px 16px; /* Smaller padding */
		    margin: 0 4px; /* Reduced margin */
		    font-size: 0.9em; /* Smaller text */
		    background-color: #007bff;
		    color: #fff;
		    border-radius: 4px; /* Less rounded corners */
		    text-decoration: none;
		    transition: background-color 0.2s;
		}
		.product-actions a:hover {
		    background-color: #0056b3;
		}
		.hand-drawn{
		color:white !important;
		}
        body { font-family: sans-serif; }
        .meal-container { display: flex; flex-wrap: wrap; justify-content: space-around; }
        .meal-item { width: 300px; margin: 10px; border: 1px solid #ccc; padding: 10px; text-align: center; }
        .meal-img img { max-width: 100%; height: auto; }
        
        .section-header-modern { border-left: 5px solid #27ae60; padding-left: 20px; margin-bottom: 40px; }
		.health-tip-card { background: #fff; border-radius: 25px; padding: 30px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); transition: 0.3s; height: 100%; position: relative; border-top: 5px solid #eee; }
		.health-tip-card:hover { transform: translateY(-10px); box-shadow: 0 15px 40px rgba(0,0,0,0.1); }
		.tip-icon-box { width: 50px; height: 50px; border-radius: 15px; display: flex; align-items: center; justify-content: center; color: #fff; font-size: 1.2rem; margin-bottom: 20px; }
		.bg-orange { background: #ff9f43; } .border-orange { border-top-color: #ff9f43; }
		.bg-blue { background: #54a0ff; } .border-blue { border-top-color: #54a0ff; }
		.bg-red { background: #ff6b6b; } .border-red { border-top-color: #ff6b6b; }
		.recommended-pill { background: #f1f2f6; color: #2f3542; padding: 5px 15px; border-radius: 50px; font-size: 0.7rem; font-weight: 700; display: inline-block; margin-top: 15px; }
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
                            <a class="nav-link" href="RemediesModule.jsp">Remedies</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="Wellness.jsp">Wellness</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="AddRemedies.jsp">Add Remedies & Wellness</a>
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
            <div class="container">
                <div id="recipeCarousel" class="carousel slide" data-bs-ride="carousel">
                    <div class="carousel-inner">

                    <h1 align="center" class="text-warning">Advanced Remedies Search</h1>
                    <p class="text-center">Discover the perfect remedies using our remedies search module feature!</p>
					<div align="center">
				    <!-- <form action="Recipe.jsp" method="get">
				    <div class="row">
				    <div class="col-md-6">
				    <label for="searchInput">Enter Ingredient or Meal Name:</label>
				        <input type="text" id="searchInput" class="form-control w-75" name="searchInput">
				    
				    </div>
				    <div class="col-md-6">
				    <select name="searchType" class="form-control mt-4 w-75">
				            <option value="i">Search by Ingredient</option>
				            <option value="s">Search by Meal Name</option>
				        </select>
				    </div>
				    </div>
				        <button type="submit" class="btn btn-dark mt-3">Search</button>
				    </form> -->
				    <br>
			    </div>
               </div>
            </div>
         </div>
      </section>
		<br><br>
        <!-- Featured Recipes -->
       <section>
            <div class="container">
                <div id="recipeCarousel" class="carousel slide" data-bs-ride="carousel">
                    <div class="carousel-inner">

                    <h1 align="center" class="text-warning">Available Homemade Remedies...</h1>
					<div align="center">
				    
					<div class="product-container">
			            <%
			            	Connection con=ConnectionProvider.getConnection();
							PreparedStatement ps = con
									.prepareStatement("select * from remedies");
							ResultSet rs = ps.executeQuery();
							while (rs.next()) 
							{
								String image_url = rs.getString("image_url");
								String id = rs.getString("id");
			            %>
			            <div class="product-card">
			               <img src="Remedy/<%=image_url%>" alt="<%=rs.getString("remedy_name")%>" class="product-image">
			                <div class="product-details">
			                	<h3 class="product-title"><%=rs.getString("remedy_name")%></h3>
			                    <h3 class="product-title"><%=rs.getString("category")%></h3>
			                    <p class="product-description">Date & Time: <%=rs.getString("created_at")%></p>
			                    <br>
			                    <div class="product-actions">
			                        <a href="InDetailRemedy.jsp?remedy_id=<%= rs.getString("id")%>" class="btn btn-dark bg-dark mb-3">Show In Detail Remedy</a>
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
      </section>
      
      <!-- Attractive Nutrition Tip Card -->
		<div class="container mt-5">
		    <div class="section-header-modern">
		        <h2 class="fw-bold">Nutrition <span class="text-success">Intelligence</span></h2>
		        <p class="text-muted">Scientifically backed food tips for a better lifestyle.</p>
		    </div>
		
		    <div class="row g-4 mt-2">
		        <!-- Tip 1: Low Calorie -->
		        <div class="col-md-4">
		            <div class="health-tip-card border-orange">
		                <div class="tip-icon-box bg-orange"><i class="fas fa-leaf"></i></div>
		                <h5>Low Calorie Foods</h5>
		                <p class="small text-muted">Focus on high-volume, low-density foods like cucumber, celery, and leafy greens to feel full while losing weight.</p>
		                <div class="recommended-pill">Try: Zucchini Noodles</div>
		            </div>
		        </div>
		
		        <!-- Tip 2: High Protein -->
		        <div class="col-md-4">
		            <div class="health-tip-card border-blue">
		                <div class="tip-icon-box bg-blue"><i class="fas fa-dumbbell"></i></div>
		                <h5>High Protein Diet</h5>
		                <p class="small text-muted">Essential for muscle repair and metabolic health. Incorporate Paneer, Greek Yogurt, and lentils into every meal.</p>
		                <div class="recommended-pill">Try: Soya Chunks Stir-fry</div>
		            </div>
		        </div>
		
		        <!-- Tip 3: Heart Healthy -->
		        <div class="col-md-4">
		            <div class="health-tip-card border-red">
		                <div class="tip-icon-box bg-red"><i class="fas fa-heartbeat"></i></div>
		                <h5>Heart Healthy Fats</h5>
		                <p class="small text-muted">Replace saturated fats with Omega-3 rich sources like walnuts, flaxseeds, and avocados to improve cholesterol.</p>
		                <div class="recommended-pill">Try: Avocado Toast</div>
		            </div>
		        </div>
		    </div>
		</div>  
    </main>    

    <!-- Footer -->
    <footer>
        <p class="text-white ">© 2025-26 CookSmart - <span class="hand-drawn">Share the Love, Share the Recipes!</span></p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
