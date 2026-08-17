<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
		.hand-drawn{
		color:aliceblue !important;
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
                    <span class="text-primary text-danger" style="font-style:italic"><%= (session.getAttribute("name") != null) ? session.getAttribute("name").toString() : "Guest" %></span>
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
        <h1 align="center" class="text-center text-warning">Add Your Remedies Here............!!</h1><br>

        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card shadow p-4">
                    <form action="AddRemedies" method="post" enctype="multipart/form-data">
                        
                        <div class="mb-3">
                            <label for="category" class="form-label">Remedy Name:</label>
                            <input type="text" class="form-control" name="remedy_name" id="remedy_name" placeholder="Enter Remedy_Name" required>
                        </div>

                        <div class="mb-3">
                        	<label for="category" class="form-label">Category: &nbsp;&nbsp;</label>
                            <select name="category" style="width:540px" required>
				                <option value="Hair Care">Hair Care</option>
				                <option value="Skin Care">Skin Care</option>
				                <option value="Face Masks">Face Masks</option>
				                <option value="Wellness">Wellness</option>
				            </select>
                        </div>

                        <div class="mb-3">
                            <label for="ingredient" class="form-label">Ingredients:</label>
                            <textarea name="ingredients" rows="2" cols="65" placeholder="Enter Ingredient" required></textarea>
                            <!-- <input type="text" class="form-control" name="ingredients" id="ingredients" placeholder="Enter Ingredient" required> -->
                        </div>

                        <div class="mb-3">
                            <label for="ingredient2" class="form-label">Instructions:</label>
                            <textarea name="instructions" rows="2" cols="65" placeholder="Enter Instructions" required></textarea>
                            <!-- <input type="text" class="form-control" name="instructions" id="instructions" placeholder="Enter Ingredient 2" required> -->
                        </div>

                        <div class="mb-3">
                            <label for="youtube" class="form-label">YouTube Video Link</label>
                            <input type="text" class="form-control" name="youtube" id="youtube" placeholder="Enter YouTube Link" required>
                        </div>

                        <div class="mb-3">
                            <label for="username" class="form-label">Uploaded By</label>
                            <input type="text" class="form-control" name="username" id="username" value="<%=session.getAttribute("name")%>" readonly>
                        </div>

                        <div class="mb-3">
                            <label for="file_name" class="form-label">Remedy Image</label>
                            <input type="file" class="form-control" name="file_name" id="file_name" required>
                        </div>

                        <div class="d-grid">
                            <button type="submit" class="btn btn-dark">
                                <b><u>Add Remedies</u></b>
                            </button>
                        </div>

                    </form>
                </div>
            </div>
        </div>

    </div>
</section>

<br><br>
      
    </main>

    <!-- Footer -->
    <footer>
        <p class="text-white ">© 2025-26 CookSmart - <span class="hand-drawn">Share the Love, Share the Recipes!</span></p>
    </footer>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
