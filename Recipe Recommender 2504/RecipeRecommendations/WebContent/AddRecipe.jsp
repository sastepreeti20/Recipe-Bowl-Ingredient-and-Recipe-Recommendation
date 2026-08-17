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
        
        .add-recipe-card { background: #ffffff; border-radius: 30px; padding: 40px; box-shadow: 0 20px 50px rgba(0,0,0,0.08); border: 1px solid #f0f0f0; }
		.section-title-form { font-weight: 700; font-size: 1rem; color: #1a1a1a; margin-bottom: 20px; text-transform: uppercase; letter-spacing: 1px; display: flex; align-items: center; }
		.form-label-custom { font-weight: 600; color: #27ae60; font-size: 0.85rem; margin-bottom: 8px; display: block; }
		.form-control-custom { width: 100%; border-radius: 12px; border: 1px solid #e0e0e0; padding: 12px 15px; background: #fdfdfd; transition: 0.3s ease; font-size: 0.9rem; }
		.form-control-custom:focus { border-color: #27ae60; background: #fff; box-shadow: 0 0 15px rgba(39, 174, 96, 0.1); outline: none; }
		.form-select-custom { width: 100%; border-radius: 12px; border: 1px solid #e0e0e0; padding: 12px 15px; background: #fdfdfd; cursor: pointer; outline: none; font-size: 0.9rem; }
		.border-end-custom { border-right: 1px solid #eee; padding-right: 30px; }
		.btn-publish-recipe { background: #1a1a1a; color: #fff; border: none; padding: 15px 50px; border-radius: 50px; font-weight: 700; font-size: 1.1rem; transition: 0.4s; box-shadow: 0 10px 20px rgba(0,0,0,0.1); }
		.btn-publish-recipe:hover { background: #27ae60; transform: translateY(-3px); box-shadow: 0 15px 30px rgba(39, 174, 96, 0.3); }
		@media (max-width: 768px) { .border-end-custom { border-right: none; padding-right: 12px; } .add-recipe-card { padding: 25px; } }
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
    
    <div class="container py-0">
    <div class="text-center mb-5">
        <h1 class="display-5 fw-bold text-dark">Add Your <span class="text-success">Recipe</span></h1>
        <p class="text-muted">Share your culinary wisdom with the CookSmart community</p>
    </div>

    <div class="row justify-content-center">
        <div class="col-lg-10">
            <div class="add-recipe-card">
                <form action="AddRecipe" method="post" enctype="multipart/form-data">
                    <div class="row g-4">
                        
                        <!-- Left Column: General Information -->
                        <div class="col-md-6 border-end-custom">
                            <h5 class="section-title-form"><i class="fas fa-info-circle me-2"></i>General Information</h5>
                            
                            <div class="mb-3">
                                <label class="form-label-custom">Recipe Name</label>
                                <input type="text" class="form-control-custom" name="recipename" placeholder="e.g. Butter Chicken" required>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label-custom">Category</label>
                                    <input type="text" class="form-control-custom" name="category" placeholder="e.g. Indian" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label-custom">Meal Type</label>
                                    <select name="meal_types" class="form-select-custom" required>
                                        <option value="Breakfast">Breakfast</option>
                                        <option value="Lunch">Lunch</option>
                                        <option value="Dinner">Dinner</option>
                                    </select>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label-custom">Cooking Time (Minutes)</label>
                                <input type="number" class="form-control-custom" name="rtime" placeholder="30" required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label-custom">YouTube Video Link</label>
                                <input type="text" class="form-control-custom" name="youtube" placeholder="https://youtube.com/..." required>
                            </div>
                        </div>

                        <!-- Right Column: Ingredients & Media -->
                        <div class="col-md-6">
                            <h5 class="section-title-form"><i class="fas fa-leaf me-2"></i>Ingredients</h5>
                            
                            <div class="row">
                                <div class="col-6 mb-3"><input type="text" class="form-control-custom" name="ingredient1" placeholder="Ingredient 1" required></div>
                                <div class="col-6 mb-3"><input type="text" class="form-control-custom" name="ingredient2" placeholder="Ingredient 2" required></div>
                                <div class="col-6 mb-3"><input type="text" class="form-control-custom" name="ingredient3" placeholder="Ingredient 3" required></div>
                                <div class="col-6 mb-3"><input type="text" class="form-control-custom" name="ingredient4" placeholder="Ingredient 4" required></div>
                            </div>

                            <h5 class="section-title-form mt-4"><i class="fas fa-camera me-2"></i>Media & Author</h5>
                            
                            <div class="mb-3">
                                <label class="form-label-custom">Recipe Display Image</label>
                                <input type="file" class="form-control-custom" name="file_name" required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label-custom">Uploaded By</label>
                                <input type="text" class="form-control-custom bg-light" name="username" value="<%=session.getAttribute("name")%>" readonly>
                            </div>
                        </div>

                        <!-- Full Width: Instructions -->
                        <div class="col-12 mt-2">
                            <h5 class="section-title-form"><i class="fas fa-list-ol me-2"></i>Cooking Procedure</h5>
                            <textarea class="form-control-custom" name="instructions" rows="4" placeholder="Step 1: Chop the onions... Step 2: Heat the oil..." required></textarea>
                        </div>

                        <!-- Submit Button -->
                        <div class="col-12 text-center mt-4">
                            <button type="submit" class="btn-publish-recipe">
                                <i class="fas fa-cloud-upload-alt me-2"></i>PUBLISH MASTERPIECE
                            </button>
                        </div>
	                    </div>
	                </form>
	            </div>
	        </div>
	    </div>
	</div>
</section>

		<br><br>
         <!-- Featured Recipes -->
        <section>
            <div class="container">
                <h2 class=" text-center my-4">Featured Recipes</h2>
                <div class="row">
                    <!-- Recipe Card 1 -->
                    <div class="col-md-4">
                        <div class="recipe-card">
                            <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTH4iafbsMjhnmEes4gOL1LQEQUeyJ2jRVqUQ&s" class="recipe-img" alt="Recipe 1">
                            
                        </div>
                    </div>
                    <!-- Recipe Card 2 -->
                    <div class="col-md-4">
                        <div class="recipe-card">
                            <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQokbdL8CAYZaROmKL9aKy9p0gV-PRbGTz6zw&s" class="recipe-img" alt="Recipe 2">
                            
                        </div>
                    </div>
                    <!-- Recipe Card 3 -->
                    <div class="col-md-4">
                        <div class="recipe-card">
                            <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTGFhA0ONMTy-T1YTZdixUfRTzA-nCo7oZbpg&s" class="recipe-img" alt="Recipe 3">
                            
                        </div>
                    </div>
                </div>
                
                
                 <div class="row">
                    <!-- Recipe Card 4 -->
                    <div class="col-md-4">
                        <div class="recipe-card">
                            <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT4It7xexh_7fFov64xM44O1bwOStHhrS49Ig&s" class="recipe-img" alt="Recipe 4">
                            
                        </div>
                    </div>
                    <!-- Recipe Card 2 -->
                    <div class="col-md-4">
                        <div class="recipe-card">
                            <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQLYeaukHei8gdb9oLOl2fM93AN5-btBDlnjg&s" class="recipe-img" alt="Recipe 5">
                            
                        </div>
                    </div>
                    <!-- Recipe Card 3 -->
                    <div class="col-md-4">
                        <div class="recipe-card">
                            <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRjw33BA7wqGozZbb7WVBOdutBMzw8pqiUAqg&s" class="recipe-img" alt="Recipe 6">
                            
                        </div>
                    </div>
                </div>
                
                
                
            </div>
        </section>

       
    </main>

    <!-- Footer -->
    <footer>
        <p class="text-white ">© 2025-26 CookSmart - <span class="hand-drawn">Share the Love, Share the Recipes!</span></p>
    </footer>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
