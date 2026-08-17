<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.util.Map, com.db.conn.ConnectionProvider, java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CookSmart | AI Recommendations</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f4f7f6; color: #2d3436; margin: 0; padding: 0; }
        .navbar { background: #111 !important; padding: 15px 0; border-bottom: 3px solid #27ae60; }
        .navbar-brand span { font-weight: 700; color: #27ae60; font-size: 1.4rem; }
        .nav-link { color: #fff !important; font-size: 0.9rem; transition: 0.3s; }
        .nav-link:hover { color: #27ae60 !important; }
        .hero-banner { background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), url('https://images.unsplash.com/photo-1495521821757-a1efb6729352?auto=format&fit=crop&w=1600&q=80'); background-size: cover; background-position: center; padding: 80px 0; color: white; text-align: center; border-radius: 0 0 50px 50px; margin-bottom: 50px; }
        .recipe-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(350px, 1fr)); gap: 25px; padding: 0 20px; max-width: 1300px; margin: 0 auto; }
        .modern-card { background: #fff; border-radius: 25px; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.05); border: none; transition: 0.4s ease; display: flex; flex-direction: column; position: relative; height: 100%; }
        .modern-card:hover { transform: translateY(-10px); box-shadow: 0 20px 40px rgba(39, 174, 96, 0.15); }
        .img-container { position: relative; height: 220px; width: 100%; overflow: hidden; }
        .img-container img { width: 100%; height: 100%; object-fit: cover; transition: 0.6s; }
        .modern-card:hover .img-container img { transform: scale(1.1); }
        .badge-type { position: absolute; top: 15px; left: 15px; background: #27ae60; color: #fff; padding: 4px 12px; border-radius: 50px; font-size: 0.65rem; font-weight: 700; text-transform: uppercase; z-index: 10; }
        .ai-insight-badge { position: absolute; bottom: 15px; left: 15px; padding: 5px 12px; border-radius: 8px; font-size: 0.65rem; font-weight: 700; color: white; z-index: 10; box-shadow: 0 4px 10px rgba(0,0,0,0.2); }
        .bg-orange { background: #f39c12 !important; } .bg-blue { background: #3498db !important; }
        .card-main { padding: 20px; flex-grow: 1; }
        .recipe-name { font-size: 1.15rem; font-weight: 700; color: #1e272e; margin-bottom: 10px; height: 2.8rem; overflow: hidden; }
        .calorie-tag { padding: 4px 12px; border-radius: 6px; font-size: 0.7rem; font-weight: 700; display: inline-flex; align-items: center; margin-bottom: 15px; }
        .bg-light-green { background: #e8f6ef; color: #27ae60; } .bg-light-red { background: #fff0f0; color: #e74c3c; }
        .nutrition-grid-bar { display: flex; align-items: center; justify-content: space-between; background: #f9f9f9; padding: 12px; border-radius: 15px; margin-bottom: 15px; border: 1px solid #eee; }
        .nutri-box { display: flex; flex-direction: column; align-items: center; flex: 1; }
        .n-val { font-size: 0.8rem; font-weight: 800; color: #111; } .n-lab { font-size: 0.6rem; color: #999; text-transform: uppercase; font-weight: 600; }
        .pill-ing { background: #f1f2f6; color: #57606f; padding: 3px 10px; border-radius: 8px; font-size: 0.65rem; font-weight: 600; margin: 2px; display: inline-block; }
        .inst-scroll { font-size: 0.78rem; color: #636e72; height: 60px; overflow-y: auto; padding: 10px; background: #fdfdfd; border-radius: 10px; margin-bottom: 15px; border-left: 3px solid #27ae60; }
        .comment-tray-wrapper { background: #fcfcfc; border-top: 1px solid #f1f1f1; padding: 15px; }
        .comment-scroll-area { max-height: 120px; overflow-y: auto; }
        .comment-item-box { background: #ffffff; border: 1px solid #edf2f7; border-radius: 10px; padding: 8px; margin-bottom: 5px; }
        .action-row { display: flex; align-items: center; justify-content: center; gap: 15px; padding: 15px; background: #fdfdfd; border-top: 1px solid #f1f1f1; }
        .heart-circle { width: 40px; height: 40px; border-radius: 50%; border: 1px solid #ffccd5; background: #fff5f6; color: #ff4757; display: flex; align-items: center; justify-content: center; cursor: pointer; transition: 0.3s; }
        .heart-circle.active { background: #ff4757; color: #fff; transform: scale(1.1); }
        .btn-vid { background: #111; color: #fff; border-radius: 10px; padding: 8px 15px; font-size: 0.75rem; font-weight: 600; text-decoration: none; }
        .comment-btn { display: block; text-align: center; background: #27ae60; color: #fff; padding: 10px; text-decoration: none; font-weight: 700; font-size: 0.8rem; transition: 0.3s; }
        footer { background: #111; color: #fff; padding: 40px 0; text-align: center; border-radius: 40px 40px 0 0; margin-top: 50px; }
    </style>
</head>
<body>

    <header>
        <nav class="navbar navbar-expand-lg navbar-dark">
            <div class="container">
                <a class="navbar-brand" href="CustomerHome.jsp"><i class="fas fa-leaf me-2 text-success"></i><span>CookSmart.</span></a>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item"><a class="nav-link" href="CustomerHome.jsp">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="Recipe.jsp">Recipes</a></li>
                        <li class="nav-item"><a class="nav-link" href="SuggestRecipe.jsp">Available</a></li>
                        <li class="nav-item"><a class="nav-link text-danger" href="index.jsp?logout"><i class="fas fa-power-off"></i></a></li>
                    </ul>
                </div>
            </div>
        </nav>
    </header>

    <main>
        <section class="hero-banner">
            <div class="container">
                <h1 class="display-4 fw-bold">Smart AI Recommendations</h1>
                <p>Curated for <b><%= session.getAttribute("name") %></b> based on ingredient-centric analysis.</p>
            </div>
        </section>

        <div class="recipe-grid mb-5">
            <%
                List<Map<String, String>> recipes = (List<Map<String, String>>) request.getAttribute("recipes");
                if (recipes != null && !recipes.isEmpty()) {
                    Connection con = ConnectionProvider.getConnection();
                    for (Map<String, String> recipe : recipes) {
                        // --- NUTRITIONAL LOGIC ---
                        double cal = Double.parseDouble(recipe.get("calories") != null ? recipe.get("calories") : "0");
                        double pro = Double.parseDouble(recipe.get("protein") != null ? recipe.get("protein") : "0");
                        double fat = Double.parseDouble(recipe.get("fat") != null ? recipe.get("fat") : "0");
                        double carb = Double.parseDouble(recipe.get("carbs") != null ? recipe.get("carbs") : "0");

                        // --- AI CATEGORIZATION ---
                        String calType = (cal < 300) ? "Low Calorie Food" : "High Energy Food";
                        String fitRec = (pro > 20) ? "Post-Workout Meal" : (carb > 40 ? "Pre-Workout Fuel" : "Balanced Nutrients");
                        String fitnessColor = fitRec.contains("Post") ? "bg-blue" : (fitRec.contains("Pre") ? "bg-orange" : "bg-success");
            %>

            <div class="modern-card">
                <div class="img-container">
                    <img src="products/<%= recipe.get("image") %>" alt="Recipe">
                    <span class="badge-type"><%= recipe.get("meal_types") %></span>
                    <div class="ai-insight-badge <%= fitnessColor %>">
                        <i class="fas fa-robot me-1"></i> <%= fitRec %>
                    </div>
                </div>

                <div class="card-main">
                    <h5 class="recipe-name"><%= recipe.get("name") %></h5>
                    
                    <span class="calorie-tag <%= cal < 300 ? "bg-light-green" : "bg-light-red" %>">
                        <i class="fas fa-info-circle me-1"></i> <%= calType %>
                    </span>

                    <div class="nutrition-grid-bar">
                        <div class="nutri-box"><span class="n-val"><%= Math.round(cal) %></span><span class="n-lab">Cal</span></div>
                        <div class="nutri-box"><span class="n-val"><%= Math.round(pro*10.0)/10.0 %>g</span><span class="n-lab">Pro</span></div>
                        <div class="nutri-box"><span class="n-val"><%= Math.round(fat*10.0)/10.0 %>g</span><span class="n-lab">Fat</span></div>
                        <div class="nutri-box"><span class="n-val"><%= Math.round(carb*10.0)/10.0 %>g</span><span class="n-lab">Carb</span></div>
                    </div>

                    <div class="pill-container">
                        <% for(int i=1; i<=4; i++) { String ing = recipe.get("ingredient"+i); if(ing != null && !ing.isEmpty()) { %>
                            <span class="pill-ing"><%= ing %></span>
                        <% } } %>
                    </div>

                    <div class="inst-scroll"><strong>Instructions:</strong> <%= recipe.get("instructions") %></div>
                </div>

                <!-- FEEDBACK SECTION -->
                <div class="comment-tray-wrapper">
                    <h6 class="tray-title"><i class="fas fa-comments me-2"></i>User Reviews</h6>
                    <div class="comment-scroll-area">
                        <%
                            PreparedStatement psC = con.prepareStatement("SELECT * FROM comment WHERE recipe=? ORDER BY id DESC LIMIT 3");
                            psC.setString(1, recipe.get("name"));
                            ResultSet rsC = psC.executeQuery();
                            boolean hasComments = false;
                            while(rsC.next()) { hasComments = true;
                        %>
                        <div class="comment-item-box">
                            <div class="d-flex justify-content-between small">
                                <span class="fw-bold text-success"><%= rsC.getString("name") %></span>
                                <span class="text-warning"><%= rsC.getString("stars") %> <i class="fas fa-star"></i></span>
                            </div>
                            <p class="comment-text-content"><%= rsC.getString("comment") %></p>
                        </div>
                        <% } if(!hasComments) { %>
                            <p class="text-center text-muted small italic">No reviews yet.</p>
                        <% } %>
                    </div>
                </div>

                <div class="action-row">
                    <% if (recipe.get("youtube") != null && !recipe.get("youtube").isEmpty()) { %>
                        <a href="<%= recipe.get("youtube") %>" target="_blank" class="btn-vid"><i class="fab fa-youtube me-2"></i>Video</a>
                    <% } %>
                    <button type="button" class="heart-circle" onclick="toggleFavorite(this, '<%= recipe.get("id") %>')"><i class="far fa-heart"></i></button>
                </div>
                <a href="Comment.jsp?recipe=<%= recipe.get("name") %>" class="comment-btn">ADD YOUR REVIEW</a>
            </div>

            <% } } else { %>
                <div class="col-12 text-center py-5"><h3>No matches found. Try searching for other ingredients!</h3></div>
            <% } %>
        </div>
    </main>

    <footer>
        <div class="container">
            <h5 class="fw-bold">CookSmart Framework</h5>
            <p class="small opacity-50">&copy; 2025-26 | Ingredient-Centric Nutritional AI</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function toggleFavorite(btn, recipeId) {
            const icon = btn.querySelector('i'); btn.classList.toggle('active');
            if (btn.classList.contains('active')) { icon.classList.replace('far', 'fas'); }
            else { icon.classList.replace('fas', 'far'); }
        }
    </script>
</body>
</html>



<%-- <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.util.Map, com.db.conn.ConnectionProvider, java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CookSmart | Recommended Recipes</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f8fafc; color: #2d3436; margin: 0; padding: 0; }
        .navbar { background: #111 !important; padding: 15px 0; border-bottom: 3px solid #27ae60; }
        .navbar-brand span { font-weight: 700; color: #27ae60; font-size: 1.5rem; letter-spacing: -1px; }
        .nav-link { color: #fff !important; font-weight: 500; margin: 0 10px; transition: 0.3s; }
        .nav-link:hover { color: #27ae60 !important; }
        .hero-banner { background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), url('https://images.unsplash.com/photo-1495521821757-a1efb6729352?auto=format&fit=crop&w=1600&q=80'); background-size: cover; background-position: center; padding: 30px 0; color: white; text-align: center; border-radius: 0 0 50px 50px; margin-bottom: 50px; }
        .recipe-card-premium { background: #fff; border-radius: 25px; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.05); border: none; transition: 0.4s ease; height: 100%; display: flex; flex-direction: column; }
        .recipe-card-premium:hover { transform: translateY(-10px); box-shadow: 0 20px 40px rgba(39, 174, 96, 0.15); }
        .card-img-box { position: relative; height: 250px; width: 100%; overflow: hidden; }
        .card-img-box img { width: 100%; height: 100%; object-fit: cover; transition: 0.5s; }
        .recipe-card-premium:hover .card-img-box img { transform: scale(1.1); }
        .badge-cat { position: absolute; top: 15px; left: 15px; background: rgba(39, 174, 96, 0.9); color: #fff; padding: 5px 15px; border-radius: 50px; font-size: 0.7rem; font-weight: 700; text-transform: uppercase; }
        .badge-time { position: absolute; bottom: 15px; right: 15px; background: rgba(0,0,0,0.6); color: #fff; padding: 5px 12px; border-radius: 50px; font-size: 0.7rem; font-weight: 600; }
        .content-wrap { padding: 25px; flex-grow: 1; }
        .nutri-bar-small { display: flex; align-items: center; justify-content: space-between; background: #f9f9f9; padding: 12px; border-radius: 15px; margin-bottom: 20px; border: 1px solid #eee; }
        .nutri-box { display: flex; flex-direction: column; align-items: center; flex: 1; }
        .n-val { font-size: 0.85rem; font-weight: 800; color: #111; }
        .n-lab { font-size: 0.6rem; color: #999; text-transform: uppercase; font-weight: 600; }
        .pill-ing { background: #e8f6ef; color: #27ae60; padding: 4px 12px; border-radius: 8px; font-size: 0.7rem; font-weight: 600; margin: 3px; display: inline-block; }
        .inst-scroll { font-size: 0.8rem; color: #636e72; height: 80px; overflow-y: auto; background: #fcfcfc; padding: 10px; border-radius: 10px; border-left: 3px solid #27ae60; margin: 15px 0; }
        .action-row { display: flex; align-items: center; justify-content: center; gap: 15px; padding: 20px; background: #fdfdfd; border-top: 1px solid #f1f1f1; }
        .heart-circle { width: 45px; height: 45px; border-radius: 50%; border: 1px solid #ffccd5; background: #fff5f6; color: #ff4757; display: flex; align-items: center; justify-content: center; cursor: pointer; transition: 0.3s; }
        .heart-circle.active { background: #ff4757; color: #fff; transform: scale(1.1); }
        .btn-vid { background: #111; color: #fff; border-radius: 10px; padding: 10px 20px; font-size: 0.8rem; font-weight: 600; text-decoration: none; }
        .btn-vid:hover { background: #ff0000; color: #fff; }
        .comment-btn { display: block; text-align: center; background: #27ae60; color: #fff; padding: 10px; text-decoration: none; font-weight: 700; font-size: 0.8rem; border-radius: 0 0 25px 25px; transition: 0.3s; }
        .comment-btn:hover { background: #1e8449; color: white; }
        .comment-tray-wrapper { background: #fcfcfc; border-top: 1px solid #f1f1f1; padding: 15px; }
		.tray-title { font-size: 0.8rem; font-weight: 700; color: #2d3436; margin-bottom: 12px; text-transform: uppercase; letter-spacing: 0.5px; }
		.comment-scroll-area { max-height: 160px; overflow-y: auto; padding-right: 5px; }
		.comment-scroll-area::-webkit-scrollbar { width: 4px; }
		.comment-scroll-area::-webkit-scrollbar-thumb { background: #dfe6e9; border-radius: 10px; }
		.comment-item-box { background: #ffffff; border: 1px solid #edf2f7; border-radius: 12px; padding: 10px; margin-bottom: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.02); }
		.user-avatar-sm { width: 24px; height: 24px; background: #e8f6ef; color: #27ae60; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 0.65rem; font-weight: 800; margin-right: 8px; }
		.user-name-text { font-size: 0.75rem; font-weight: 700; color: #111; }
		.rating-badge { background: #fff9db; color: #f1c40f; padding: 2px 8px; border-radius: 50px; font-size: 0.65rem; font-weight: 800; }
		.comment-text-content { font-size: 0.75rem; color: #636e72; margin: 0; line-height: 1.4; }
        footer { background: #111; color: #fff; padding: 40px 0; text-align: center; border-radius: 40px 40px 0 0; margin-top: 50px; } 	
    </style>
</head>
<body>

    <header>
        <nav class="navbar navbar-expand-lg navbar-dark">
            <div class="container">
                <a class="navbar-brand" href="CustomerHome.jsp">
                    <i class="fas fa-leaf me-2 text-success"></i><span>CookSmart.</span>
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"><span class="navbar-toggler-icon"></span></button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item"><a class="nav-link" href="CustomerHome.jsp">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="Recipe.jsp">Recipes</a></li>
                        <li class="nav-item"><a class="nav-link" href="SuggestRecipe.jsp">Available</a></li>
                        <li class="nav-item"><a class="nav-link" href="AddRecipe.jsp">Add Recipe</a></li>
                        <li class="nav-item"><a class="nav-link text-danger" href="index.jsp?logout"><i class="fas fa-power-off"></i></a></li>
                    </ul>
                </div>
            </div>
        </nav>
    </header>

    <main>
        <!-- Hero Section -->
        <section class="hero-banner">
            <div class="container">
                <h1 class="display-4 fw-bold">Smart Recommendations</h1>
                <p>Hello, <%= (session.getAttribute("name") != null) ? session.getAttribute("name") : "Guest" %>! Here are the best matches for your ingredients.</p>
            </div>
        </section>

        <div class="container mb-5">
            <div class="row g-4">
                <%
                    List<Map<String, String>> recipes = (List<Map<String, String>>) request.getAttribute("recipes");
                    if (recipes != null && !recipes.isEmpty()) {
                        for (Map<String, String> recipe : recipes) {
                            // Safe parsing and rounding for nutrition
                            double cal = Double.parseDouble(recipe.get("calories") != null ? recipe.get("calories") : "0");
                            double pro = Double.parseDouble(recipe.get("protein") != null ? recipe.get("protein") : "0");
                            double fat = Double.parseDouble(recipe.get("fat") != null ? recipe.get("fat") : "0");
                            double carb = Double.parseDouble(recipe.get("carbs") != null ? recipe.get("carbs") : "0");
                %>

                <div class="col-lg-4 col-md-6">
                    <div class="recipe-card-premium">
                        <!-- Image & Badges -->
                        <div class="card-img-box">
                            <img src="products/<%= recipe.get("image") %>" alt="Recipe">
                            <span class="badge-cat"><%= recipe.get("category") %></span>
                            <div class="badge-time"><i class="far fa-clock me-1"></i> <%= recipe.get("time") %>m</div>
                        </div>

                        <!-- Card Body -->
                        <div class="content-wrap">
                            <h5 class="recipe-name"><%= recipe.get("name") %></h5>

                            <!-- Nutrition Bar -->
                            <div class="nutri-bar-small">
                                <div class="nutri-box"><span class="n-val"><%= Math.round(cal) %></span><span class="n-lab">Cal</span></div>
                                <div class="nutri-box"><span class="n-val"><%= Math.round(pro*10.0)/10.0 %>g</span><span class="n-lab">Pro</span></div>
                                <div class="nutri-box"><span class="n-val"><%= Math.round(fat*10.0)/10.0 %>g</span><span class="n-lab">Fat</span></div>
                                <div class="nutri-box"><span class="n-val"><%= Math.round(carb*10.0)/10.0 %>g</span><span class="n-lab">Carb</span></div>
                            </div>

                            <!-- Ingredients -->
                            <div class="mb-3">
                                <% for(int i=1; i<=4; i++) { 
                                    String ing = recipe.get("ingredient"+i); 
                                    if(ing != null && !ing.isEmpty()) { %>
                                    <span class="pill-ing"><%= ing %></span>
                                <% } } %>
                            </div>

                            <div class="inst-scroll">
                                <strong>Instructions:</strong> <%= recipe.get("instructions") %>
                            </div>
                        </div>
                        
                        <!-- START: Attractive Comment Section -->
				<div class="comment-tray-wrapper">
				    <h6 class="tray-title"><i class="fas fa-comments me-2"></i>Community Reviews</h6>
				    <div class="comment-scroll-area">
				        <%
				            // Fetching comments for the current recipe name
				            Connection conC = com.db.conn.ConnectionProvider.getConnection();
				            PreparedStatement psC = conC.prepareStatement("SELECT * FROM comment WHERE recipe=? ORDER BY id DESC");
				            psC.setString(1, recipe.get("name"));
				            ResultSet rsC = psC.executeQuery();
				            boolean hasData = false;
				
				            while(rsC.next()) {
				                hasData = true;
				                String uName = rsC.getString("name");
				                String firstLetter = (uName != null && !uName.isEmpty()) ? uName.substring(0,1).toUpperCase() : "U";
				        %>
				            <div class="comment-item-box">
				                <div class="d-flex justify-content-between align-items-center mb-1">
				                    <div class="d-flex align-items-center">
				                        <div class="user-avatar-sm"><%= firstLetter %></div>
				                        <span class="user-name-text"><%= uName %></span>
				                    </div>
				                    <span class="rating-badge"><%= rsC.getString("stars") %> <i class="fas fa-star"></i></span>
				                </div>
				                <p class="comment-text-content"><%= rsC.getString("comment") %></p>
				            </div>
				        <% 
				            } 
				            if(!hasData) { 
				        %>
				            <div class="text-center py-3">
				                <p class="text-muted small italic mb-0">No reviews yet. Be the first to cook this!</p>
				            </div>
				        <% } %>
				    </div>
				</div>
				<!-- END: Comment Section -->

                        <!-- Action Buttons -->
                        <div class="action-row">
                            <% if (recipe.get("youtube") != null && !recipe.get("youtube").isEmpty()) { %>
                                <a href="<%= recipe.get("youtube") %>" target="_blank" class="btn-vid"><i class="fab fa-youtube me-2"></i>Video</a>
                            <% } %>
                            <button type="button" class="heart-circle" onclick="toggleFavorite(this, '<%= recipe.get("id") %>')"><i class="far fa-heart"></i></button>
                        </div>
                        <a href="Comment.jsp?recipe=<%= recipe.get("name") %>" class="comment-btn">ADD FEEDBACK</a>
                    </div>
                </div>

                <% } } else { %>
                    <div class="col-12 text-center py-5">
                        <img src="https://cdn-icons-png.flaticon.com/512/5058/5058432.png" style="width:100px; opacity:0.5;">
                        <h3 class="mt-4 text-muted">No recipes found for these ingredients.</h3>
                        <a href="CustomerHome.jsp" class="btn btn-success rounded-pill px-4 mt-3">Try Different Ingredients</a>
                    </div>
                <% } %>
            </div>
        </div>
    </main>

    <footer>
        <div class="container">
            <h5 class="fw-bold">CookSmart Intelligence</h5>
            <p class="small opacity-50">&copy; 2025-26 | Ingredient-Centric Nutritional Framework</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function toggleFavorite(btn, recipeId) {
            const icon = btn.querySelector('i');
            btn.classList.toggle('active');
            if (btn.classList.contains('active')) {
                icon.classList.replace('far', 'fas');
            } else {
                icon.classList.replace('fas', 'far');
            }
        }
    </script>
</body>
</html> --%>