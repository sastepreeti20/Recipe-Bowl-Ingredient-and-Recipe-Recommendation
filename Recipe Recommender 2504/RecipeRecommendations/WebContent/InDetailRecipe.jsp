<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="com.db.conn.ConnectionProvider, java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CookSmart | Premium Recipe Analysis</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #fcfcfc; color: #2d3436; margin: 0; padding: 0; }
        .navbar { background: #111 !important; padding: 18px 0; border-bottom: 4px solid #27ae60; }
        .navbar-brand span { font-weight: 700; color: #27ae60; font-size: 1.6rem; letter-spacing: -1px; }
        .nav-link { color: #fff !important; font-weight: 500; margin: 0 15px; transition: 0.3s; font-size: 0.9rem; }
        .nav-link:hover { color: #27ae60 !important; transform: translateY(-2px); }
        .horizontal-header { height: 450px; background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1920&q=80'); background-size: cover; background-position: center; background-attachment: fixed; display: flex; align-items: center; justify-content: center; text-align: center; color: white; }
        .header-content h1 { font-family: 'Playfair Display', serif; font-size: 4rem; margin-bottom: 10px; }
        .header-content p { font-size: 1.2rem; opacity: 0.9; letter-spacing: 2px; text-transform: uppercase; }
        .main-recipe-card { background: #fff; border-radius: 40px; overflow: hidden; box-shadow: 0 30px 60px rgba(0,0,0,0.12); border: none; max-width: 1100px; margin: -100px auto 60px; display: flex; flex-wrap: wrap; position: relative; z-index: 10; }
        .main-recipe-img { width: 50%; min-height: 600px; object-fit: cover; }
        .main-recipe-info { width: 50%; padding: 60px; background: #fff; }
        .recipe-badge { background: #e8f6ef; color: #27ae60; padding: 6px 15px; border-radius: 50px; font-weight: 700; font-size: 0.75rem; text-transform: uppercase; display: inline-block; margin-bottom: 20px; }
        .recipe-title-detailed { font-family: 'Playfair Display', serif; font-size: 3rem; color: #111; margin-bottom: 20px; }
        .stat-grid { display: flex; gap: 30px; margin-bottom: 40px; border-bottom: 1px solid #eee; padding-bottom: 20px; }
        .stat-item { text-align: center; }
        .stat-item i { color: #27ae60; font-size: 1.2rem; display: block; margin-bottom: 5px; }
        .stat-item span { font-size: 0.85rem; font-weight: 600; color: #777; }
        .nutrition-grid-bar { display: flex; align-items: center; justify-content: space-between; background: #ffffff; padding: 10px 15px; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); border: 1px solid #f1f1f1; margin: 15px 0; width: 100%; }
		.nutri-item-box { display: flex; align-items: center; gap: 8px; flex: 1; justify-content: center; }
		.nutri-item-box i { font-size: 1.1rem; }
		.nutri-data { display: flex; flex-direction: column; line-height: 1.1; }
		.n-val { font-size: 0.9rem; font-weight: 800; color: #2d3436; white-space: nowrap; }
		.n-lab { font-size: 0.65rem; font-weight: 600; color: #b2bec3; text-transform: uppercase; letter-spacing: 0.5px; }
        .ing-section h4, .inst-section h4 { font-weight: 700; margin-bottom: 20px; color: #27ae60; }
        .ing-list-item { list-style: none; padding: 10px 0; border-bottom: 1px solid #f9f9f9; font-size: 0.95rem; display: flex; align-items: center; }
        .ing-list-item i { margin-right: 15px; color: #27ae60; }
        .instruction-para { line-height: 1.8; color: #555; text-align: justify; background: #fcfcfc; padding: 20px; border-radius: 15px; border-left: 5px solid #27ae60; }
        .btn-video-premium { background: #111; color: #fff; padding: 15px 40px; border-radius: 50px; text-decoration: none; font-weight: 600; display: inline-block; transition: 0.4s; margin-top: 30px; }
        .btn-video-premium:hover { background: #ff0000; color: #fff; box-shadow: 0 10px 20px rgba(255,0,0,0.3); transform: scale(1.05); }
        .small-card-container { display: grid; grid-template-columns: repeat(auto-fill, minmax(250px, 1fr)); gap: 20px; margin-top: 40px; }
        .homemade-card { position: relative; border-radius: 20px; overflow: hidden; height: 300px; box-shadow: 0 10px 25px rgba(0,0,0,0.1); cursor: pointer; border: none; transition: 0.3s; }
        .homemade-card img { width: 100%; height: 100%; object-fit: cover; transition: 0.5s; }
        .homemade-card:hover img { transform: scale(1.1); }
        .homemade-overlay { position: absolute; inset: 0; background: linear-gradient(transparent, rgba(0,0,0,0.8)); display: flex; align-items: flex-end; padding: 25px; transition: 0.3s; }
        .homemade-overlay h5 { color: #fff; font-weight: 700; margin: 0; font-size: 1.2rem; text-shadow: 0 2px 4px rgba(0,0,0,0.5); }
        .section-heading-custom { text-align: center; margin: 60px 0 40px; font-family: 'Playfair Display', serif; font-size: 2.5rem; }
        footer { background: #000; color: #fff; padding: 60px 0 30px; text-align: center; border-radius: 60px 60px 0 0; }
        @media (max-width: 992px) { .main-recipe-card { flex-direction: column; margin: 20px; } .main-recipe-img, .main-recipe-info { width: 100%; } .main-recipe-img { min-height: 400px; } }
    </style>
</head>
<body>

    <header>
        <nav class="navbar navbar-expand-lg">
            <div class="container">
                <a class="navbar-brand" href="CustomerHome.jsp">
                    <i class="fas fa-utensils me-2 text-success"></i><span>CookSmart.</span>
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"><span class="navbar-toggler-icon"></span></button>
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
        <!-- Horizontal Visual Header -->
        <!-- <div class="horizontal-header">
            <div class="header-content">
                <p>Welcome to User Dashboard</p>
                <h1>Gourmet <span class="text-success">Inspiration</span></h1>
                <p class="small">Cooking is an art, and you're the artist.</p>
            </div>
        </div> -->
		<br><br><br><br><br><br>
        <div class="container">
            <%
                String recipe_id = request.getParameter("recipe_id");
                Connection con = ConnectionProvider.getConnection();
                PreparedStatement ps = con.prepareStatement("SELECT * FROM recipes WHERE id=?");
                ps.setString(1, recipe_id);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
            %>

            <!-- RECOMMENDED PREMIUM CARD -->
            <div class="main-recipe-card">
                <img src="products/<%= rs.getString("file_name") %>" class="main-recipe-img" alt="Hero Recipe">
                
                <div class="main-recipe-info">
                    <span class="recipe-badge"><%= rs.getString("category") %></span>
                    <h1 class="recipe-title-detailed"><%= rs.getString("recipename") %></h1>
                    
                    <div class="stat-grid">
                        <div class="stat-item"><i class="far fa-clock"></i><span><%= rs.getString("rtime") %> MINS</span></div>
                        <div class="stat-item"><i class="fas fa-fire"></i><span>PREMIUM</span></div>
                        <div class="stat-item"><i class="fas fa-utensils"></i><span>HEALTHY</span></div>
                    </div>
                    
                    <!-- Real-Time Nutritional Values -->
				    <div class="ing-section mb-5">
                        <h4><i class="fas fa-leaf me-2"></i>Nutritional Value of this Recipe</h4>
                        <div class="nutrition-grid-bar">
                            <%
                                // Pre-parsing values to handle rounding logic
                                double cal = rs.getString("calories") != null ? Double.parseDouble(rs.getString("calories")) : 0;
                                double pro = rs.getString("protein") != null ? Double.parseDouble(rs.getString("protein")) : 0;
                                double fat = rs.getString("fat") != null ? Double.parseDouble(rs.getString("fat")) : 0;
                                double carb = rs.getString("carbs") != null ? Double.parseDouble(rs.getString("carbs")) : 0;
                            %>
                            
                            <div class="nutri-item-box">
                                <i class="fas fa-fire-alt" style="color: #ff7675;"></i>
                                <div class="nutri-data">
                                    <!-- Round to whole number for Calories -->
                                    <span class="n-val"><%= Math.round(cal) %></span>
                                    <span class="n-lab">Cal</span>
                                </div>
                            </div>
                            
                            <div class="nutri-item-box">
                                <i class="fas fa-dumbbell" style="color: #74b9ff;"></i>
                                <div class="nutri-data">
                                    <!-- Round to 1 decimal point for Protein -->
                                    <span class="n-val"><%= Math.round(pro * 10.0) / 10.0 %>g</span>
                                    <span class="n-lab">Pro</span>
                                </div>
                            </div>
                            
                            <div class="nutri-item-box">
                                <i class="fas fa-tint" style="color: #fab1a0;"></i>
                                <div class="nutri-data">
                                    <!-- Round to 1 decimal point for Fat -->
                                    <span class="n-val"><%= Math.round(fat * 10.0) / 10.0 %>g</span>
                                    <span class="n-lab">Fat</span>
                                </div>
                            </div>
                            
                            <div class="nutri-item-box">
                                <i class="fas fa-bread-slice" style="color: #ffeaa7;"></i>
                                <div class="nutri-data">
                                    <!-- Round to 1 decimal point for Carbs -->
                                    <span class="n-val"><%= Math.round(carb * 10.0) / 10.0 %>g</span>
                                    <span class="n-lab">Carb</span>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="ing-section mb-5">
                        <h4><i class="fas fa-leaf me-2"></i>Ingredients</h4>
                        <div class="row">
                            <% for (int i = 1; i <= 4; i++) { 
                                String ing = rs.getString("ingredient" + i);
                                if (ing != null && !ing.isEmpty()) { %>
                                <div class="col-6 ing-list-item"><i class="fas fa-check-circle"></i> <%= ing %></div>
                            <% } } %>
                        </div>
                    </div>

                    <div class="inst-section">
                        <h4><i class="fas fa-book-open me-2"></i>Preparation</h4>
                        <p class="instruction-para"><%= rs.getString("instructions") %></p>
                    </div>

                    <% if (rs.getString("youtube") != null && !rs.getString("youtube").isEmpty()) { %>
                        <a href="<%= rs.getString("youtube") %>" target="_blank" class="btn-video-premium">
                            <i class="fab fa-youtube me-2"></i> WATCH MASTERCLASS
                        </a>
                    <% } %>
                </div>
            </div>
            <% } %>

            <!-- HOMEMADE MINI CARDS SECTION -->
            <h2 class="section-heading-custom">Our Homemade <span class="text-success">Favorites</span></h2>
            <div class="small-card-container pb-5">
                <%
                    PreparedStatement ps2 = con.prepareStatement("SELECT * FROM recipes LIMIT 8");
                    ResultSet rs2 = ps2.executeQuery();
                    while (rs2.next()) {
                %>
                <div class="card homemade-card" onclick="location.href='InDetailRecipe.jsp?recipe_id=<%= rs2.getString("id") %>'">
                    <img src="products/<%= rs2.getString("file_name") %>" alt="item">
                    <div class="homemade-overlay">
                        <h5><%= rs2.getString("recipename") %></h5>
                    </div>
                </div>
                <% } %>
            </div>
        </div>
    </main>

    <footer>
        <div class="container">
            <h3 class="fw-bold text-success">CookSmart.</h3>
            <p class="opacity-50 mt-3 mb-4">Crafting the future of ingredient-centric nutrition through smart recommendations.</p>
            <div class="d-flex justify-content-center gap-4 mb-4">
                <a href="#" class="text-white"><i class="fab fa-instagram fa-lg"></i></a>
                <a href="#" class="text-white"><i class="fab fa-twitter fa-lg"></i></a>
                <a href="#" class="text-white"><i class="fab fa-facebook fa-lg"></i></a>
            </div>
            <p class="small opacity-50">&copy; 2026 CookSmart Framework | Shared with Love.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>