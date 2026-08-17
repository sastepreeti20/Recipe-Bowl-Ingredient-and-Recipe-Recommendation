<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
  <title>CookSmart | Intelligent Nutrition Framework</title>

  <!-- Google Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
  <!-- Bootstrap & Icons -->
  <link rel="stylesheet" type="text/css" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.0/dist/css/bootstrap.min.css" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css" />

  <style>
    body { font-family: 'Poppins', sans-serif; background-color: #f8fafc; color: #2d3436; margin: 0; padding: 0; }
    .navbar { background: #ffffff !important; padding: 15px 0; border-bottom: 1px solid #eee; box-shadow: 0 2px 15px rgba(0,0,0,0.05); }
    .navbar-brand span { font-weight: 700; color: #27ae60; font-size: 1.6rem; letter-spacing: -1px; }
    .nav-link { color: #1e272e !important; font-weight: 500; margin: 0 10px; transition: 0.3s; }
    .nav-link:hover { color: #27ae60 !important; }
    .hero_area { height: 85vh; background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://images.unsplash.com/photo-1543353071-873f17a7a088?auto=format&fit=crop&w=1920&q=80'); background-size: cover; background-position: center; display: flex; align-items: center; justify-content: center; text-align: center; color: white; border-radius: 0 0 50px 50px; }
    .hero-content h1 { font-size: 4rem; font-weight: 700; margin-bottom: 20px; }
    .hero-content p { font-size: 1.2rem; opacity: 0.9; max-width: 700px; margin: 0 auto 30px; }
    .btn-main { background: #27ae60; color: white; padding: 15px 40px; border-radius: 50px; font-weight: 600; text-decoration: none; transition: 0.3s; border: none; }
    .btn-main:hover { background: #1e8449; color: white; transform: translateY(-3px); box-shadow: 0 10px 20px rgba(39, 174, 96, 0.3); }
    .feature-section { padding: 80px 0; }
    .small-card { background: #fff; border-radius: 20px; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.05); border: none; transition: 0.4s; height: 100%; position: relative; }
    .small-card:hover { transform: translateY(-10px); box-shadow: 0 20px 40px rgba(39, 174, 96, 0.15); }
    .card-img-top { height: 200px; object-fit: cover; }
    .card-body { padding: 25px; }
    .card-title { font-weight: 700; color: #1e272e; margin-bottom: 10px; }
    .nutrition-chip { background: #e8f6ef; color: #27ae60; padding: 4px 12px; border-radius: 50px; font-size: 0.75rem; font-weight: 700; display: inline-block; margin-bottom: 10px; }
    .about_section { background: white; padding: 100px 0; }
    .about-img { border-radius: 30px; box-shadow: 20px 20px 0px #27ae60; }
    .footer_section { background: #1e272e; color: white; padding: 80px 0 20px; border-radius: 50px 50px 0 0; }
    .footer-logo { color: #27ae60; font-weight: 700; font-size: 1.5rem; text-decoration: none; }
  </style>
</head>
<body>

<% if(request.getParameter("logout")!=null) { out.println("<script>alert('Logout Successful! Come back soon.');</script>"); } %>

  <!-- Header Section Unchanged Menus -->
  <header class="header_section sticky-top">
    <div class="container">
      <nav class="navbar navbar-expand-lg">
        <a class="navbar-brand" href="index.jsp"><span>CookSmart.</span></a>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent">
          <i class="fa fa-bars"></i>
        </button>
        <div class="collapse navbar-collapse" id="navbarSupportedContent">
          <ul class="navbar-nav mx-auto">
            <li class="nav-item active"><a class="nav-link" href="index.jsp">Home</a></li>
            <li class="nav-item"><a class="nav-link" href="CustomerLogin.jsp">User</a></li>
            <li class="nav-item"><a class="nav-link" href="adminLogin.jsp">Admin</a></li>
            <!-- <li class="nav-item"><a class="nav-link" href="#">About</a></li> -->
            <li class="nav-item"><a class="nav-link" href="ContactUs.jsp">Contact Us</a></li>
          </ul>
          <div class="user_option">
            <a href="CustomerLogin.jsp" class="btn btn-outline-success rounded-pill px-4"><i class="fa fa-user mr-2"></i>Login</a>
          </div>
        </div>
      </nav>
    </div>
  </header>

  <!-- Impactful Hero -->
  <div class="hero_area">
    <div class="container">
      <div class="hero-content">
        <h1>Smart Ingredients.<br><span style="color: #27ae60;">Precision Nutrition.</span></h1>
        <p>An Ingredient-Centric Recipe Framework designed to estimate the nutritional value of your food in real-time.</p>
        <a href="CustomerLogin.jsp" class="btn-main">Get Started Now <i class="fa fa-arrow-right ml-2"></i></a>
      </div>
    </div>
  </div>

  <!-- Attractive Small Recipe Feature Cards -->
  <section class="feature-section">
    <div class="container">
      <div class="text-center mb-5">
        <h2 class="font-weight-bold">How CookSmart <span class="text-success">Works</span></h2>
        <p class="text-muted">Real-time data for real-time cooking.</p>
      </div>
      <div class="row">
        <div class="col-md-4 mb-4">
          <div class="small-card">
            <img src="https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=500&q=80" class="card-img-top" alt="Salad">
            <div class="card-body">
              <span class="nutrition-chip">Real-Time Estimation</span>
              <h5 class="card-title">Nutrient Analysis</h5>
              <p class="small text-muted">Input your ingredients and instantly see the calorie, protein, and fat breakdown.</p>
            </div>
          </div>
        </div>
        <div class="col-md-4 mb-4">
          <div class="small-card">
            <img src="https://images.unsplash.com/photo-1473093226795-af9932fe5856?auto=format&fit=crop&w=500&q=80" class="card-img-top" alt="Pasta">
            <div class="card-body">
              <span class="nutrition-chip">Ingredient-Centric</span>
              <h5 class="card-title">Smart Suggestion</h5>
              <p class="small text-muted">Our AI-framework recommends the best recipes based on what you have in your fridge.</p>
            </div>
          </div>
        </div>
        <div class="col-md-4 mb-4">
          <div class="small-card">
            <img src="https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80" class="card-img-top" alt="Smoothie">
            <div class="card-body">
              <span class="nutrition-chip">Wellness First</span>
              <h5 class="card-title">Dietary Sync</h5>
              <p class="small text-muted">Filter recipes by dietary restrictions and goals to stay on track with your health.</p>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- About Section Redesign -->
  <section class="about_section">
    <div class="container">
      <div class="row align-items-center">
        <div class="col-md-6">
          <img src="https://images.unsplash.com/photo-1556910103-1c02745aae4d?auto=format&fit=crop&w=600&q=80" class="img-fluid about-img" alt="Cooking">
        </div>
        <div class="col-md-6 pl-md-5">
          <h2 class="font-weight-bold mb-4">We Are <span class="text-success">CookSmart</span></h2>
          <p class="text-muted">Users can easily input their available ingredients through a simple and interactive interface. The system features a comprehensive recipe database that includes a wide variety of recipes categorized by primary ingredients, cuisine types, and dietary restrictions.</p>
          <a href="#" class="btn btn-success rounded-pill px-5 mt-3 shadow">Learn More</a>
        </div>
      </div>
    </div>
  </section>

  <!-- Footer Section -->
  <footer class="footer_section">
    <div class="container">
      <div class="row">
        <div class="col-md-4">
          <a href="#" class="footer-logo">CookSmart.</a>
          <p class="small mt-3 opacity-75">Advanced Ingredient-Centric Recipe Recommendation Framework.</p>
          <div class="mt-4">
            <a href="#" class="text-white mr-3"><i class="fab fa-facebook-f"></i></a>
            <a href="#" class="text-white mr-3"><i class="fab fa-instagram"></i></a>
            <a href="#" class="text-white"><i class="fab fa-twitter"></i></a>
          </div>
        </div>
        <div class="col-md-4">
          <h5 class="font-weight-bold mb-4">Contact Support</h5>
          <p class="small mb-2"><i class="fa fa-map-marker-alt mr-2 text-success"></i> Pune, India</p>
          <p class="small mb-2"><i class="fa fa-phone mr-2 text-success"></i> +91 9876543210</p>
          <p class="small"><i class="fa fa-envelope mr-2 text-success"></i> support@cooksmart.com</p>
        </div>
        <div class="col-md-4">
          <h5 class="font-weight-bold mb-4">Newsletter</h5>
          <div class="input-group">
            <input type="text" class="form-control rounded-left" placeholder="Your Email">
            <div class="input-group-append"><button class="btn btn-success px-4" type="button">Join</button></div>
          </div>
        </div>
      </div>
      <hr class="mt-5 mb-4" style="border-top: 1px solid rgba(255,255,255,0.1);">
      <p class="text-center small opacity-50">&copy; 2025-26 CookSmart Framework. All Rights Reserved.</p>
    </div>
  </footer>

  <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>