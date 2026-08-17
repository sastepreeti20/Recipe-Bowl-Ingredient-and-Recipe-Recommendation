<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CookSmart | Yoga & Fitness Hub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">

    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f0f4f2; color: #2d3436; margin: 0; padding: 0; }
        .navbar { background: #111 !important; padding: 18px 0; border-bottom: 4px solid #27ae60; }
        .navbar-brand span { font-weight: 700; color: #27ae60; font-size: 1.6rem; letter-spacing: -1px; }
        .nav-link { color: #fff !important; font-weight: 500; margin: 0 12px; transition: 0.3s ease; font-size: 0.9rem; }
        .nav-link:hover { color: #27ae60 !important; transform: translateY(-2px); }
        .hero-fitness { height: 450px; background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?auto=format&fit=crop&w=1920&q=80'); background-size: cover; background-position: center; background-attachment: fixed; display: flex; align-items: center; justify-content: center; color: white; border-radius: 0 0 50px 50px; text-align: center; }
        .hero-fitness h1 { font-family: 'Playfair Display', serif; font-size: 3.5rem; margin-bottom: 10px; }
        .hero-fitness p { font-size: 1.1rem; opacity: 0.9; letter-spacing: 3px; text-transform: uppercase; }
        .bmi-card-wrapper { max-width: 900px; margin: -100px auto 60px; position: relative; z-index: 10; padding: 0 15px; }
        .bmi-main-card { background: rgba(255, 255, 255, 0.95); backdrop-filter: blur(10px); border-radius: 40px; box-shadow: 0 25px 50px rgba(0,0,0,0.15); border: none; overflow: hidden; display: flex; flex-wrap: wrap; }
        .bmi-visual { width: 40%; background: linear-gradient(45deg, #27ae60, #1e8449); color: white; padding: 50px; display: flex; flex-direction: column; justify-content: center; align-items: center; text-align: center; }
        .bmi-form-side { width: 60%; padding: 50px; background: #fff; }
        .input-group-custom { position: relative; margin-bottom: 25px; }
        .input-group-custom i { position: absolute; left: 15px; top: 15px; color: #27ae60; font-size: 1.1rem; }
        .form-control-fitness { width: 100%; height: 50px; padding-left: 45px; border-radius: 12px; border: 1px solid #eee; background: #f9f9f9; transition: 0.3s; }
        .form-control-fitness:focus { border-color: #27ae60; box-shadow: none; background: #fff; outline: none; }
        .bmi-btn { background: #111; color: #fff; font-size: 1rem; font-weight: 700; padding: 15px 0; border: none; border-radius: 12px; cursor: pointer; width: 100%; transition: 0.3s; text-transform: uppercase; letter-spacing: 1px; }
        .bmi-btn:hover { background: #27ae60; transform: translateY(-3px); box-shadow: 0 10px 20px rgba(39, 174, 96, 0.3); }
        .fitness-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 20px; margin-bottom: 60px; }
        .fitness-item-card { background: white; border-radius: 20px; padding: 30px; text-align: center; box-shadow: 0 10px 20px rgba(0,0,0,0.03); transition: 0.3s; border-bottom: 4px solid transparent; }
        .fitness-item-card:hover { transform: translateY(-10px); border-color: #27ae60; }
        .fitness-item-card i { font-size: 2.5rem; color: #27ae60; margin-bottom: 20px; }
        .fitness-sync-card { background: #fff; border-radius: 30px; overflow: hidden; box-shadow: 0 15px 40px rgba(0,0,0,0.05); height: 100%; border: 1px solid #eee; }
		.sync-header { padding: 15px 25px; font-weight: 700; font-size: 0.8rem; letter-spacing: 1px; display: flex; justify-content: space-between; align-items: center; }
		.sync-body { padding: 30px; }
		.sync-img { width: 100%; height: 180px; object-fit: cover; border-radius: 20px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
		.sync-list { list-style: none; padding: 0; margin: 20px 0; }
		.sync-list li { font-size: 0.85rem; font-weight: 600; color: #57606f; margin-bottom: 8px; display: flex; align-items: center; }
		.sync-list li i { margin-right: 10px; font-size: 0.7rem; }
        footer { background: #000; color: #fff; padding: 60px 0 20px; text-align: center; border-radius: 60px 60px 0 0; }
        @media (max-width: 992px) { .bmi-main-card { flex-direction: column; } .bmi-visual, .bmi-form-side { width: 100%; } .bmi-visual { padding: 30px; } }
    </style>
</head>
<body>
<%
    if(request.getParameter("Insert")!=null) {
        out.println("<script>alert('Feedback Added Successful...!')</script>");
    }
%>
    <header>
        <nav class="navbar navbar-expand-lg">
            <div class="container">
                <a class="navbar-brand" href="CustomerHome.jsp">
                    <i class="fas fa-heartbeat me-2 text-success"></i><span>CookSmart.</span>
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"><span class="navbar-toggler-icon"></span></button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item"><a class="nav-link" href="CustomerHome.jsp">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="FitnessModule.jsp">BMI Calculator</a></li>
                        <li class="nav-item"><a class="nav-link" href="https://www.artofliving.org/in-en/search/course#start_date_from=2025-10-01&start_date_to=2026-10-01&include_private=&start_time_from=&start_time_to=&distance=30&ctype=313040%2C12371%2C338000%2C313040%2C510212%2C74889%2C12519%2C56368%2C847760%2C338000%2C337993%2C377155%2C12415%2C339715%2C12410%2C12410%2C337971%2C368348%2C337981%2C532059%2C68476%2C337987%2C384231%2C384224&course_language=&type=userlocation&country=in&add_extra_info=1&has_voucher=0&metrics=1&current_day_time_from=13.6" target="_blank">Yoga & Fitness</a></li>
                        <li class="nav-item"><a class="nav-link text-danger" href="index.jsp?logout"><i class="fas fa-power-off"></i></a></li>
                    </ul>
                </div>
            </div>
        </nav>
    </header>

    <main>
        <!-- Horizontal Parallax Header -->
        <%-- <section class="hero-fitness">
            <div class="container">
                <p>Nourish • Move • Meditate</p>
                <h1>Mindful <span class="text-success">Movement</span></h1>
                <p class="small">Elevate your health journey, <%= (session.getAttribute("name") != null) ? session.getAttribute("name") : "Guest" %></p>
            </div>
        </section> --%>
		<br><br><br><br><br><br>
        <!-- Recommended Feature: BMI Calculator Card -->
        <div class="bmi-card-wrapper">
            <div class="bmi-main-card">
                <div class="bmi-visual">
                    <i class="fas fa-weight mb-3" style="font-size: 4rem;"></i>
                    <h3 class="fw-bold">BMI Analyzer</h3>
                    <p class="small opacity-75">Body Mass Index (BMI) is a simple index of weight-for-height that is commonly used to classify underweight, overweight and obesity.</p>
                </div>
                <div class="bmi-form-side">
                    <h4 class="fw-bold mb-4 text-dark">Calculate Your Score</h4>
                    <form action="BMICalculator" method="post">
                        <div class="input-group-custom">
                            <i class="fas fa-balance-scale"></i>
                            <input type="number" name="weight" class="form-control-fitness" step="0.1" placeholder="Weight (kg)" required>
                        </div>
                        <div class="input-group-custom">
                            <i class="fas fa-ruler-vertical"></i>
                            <input type="number" name="height" class="form-control-fitness" step="0.1" placeholder="Height (cm)" required>
                        </div>
                        <div class="input-group-custom">
                            <i class="fas fa-calendar-alt"></i>
                            <input type="number" name="age" class="form-control-fitness" step="1" placeholder="Your Age" required>
                        </div>
                        <button type="submit" class="bmi-btn">Analyze My Fitness</button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Fitness Features Grid -->
        <div class="container pb-5">
            <div class="text-center mb-5">
                <h2 style="font-family:'Playfair Display', serif; font-size: 2.5rem;">Holistic <span class="text-success">Services</span></h2>
                <hr class="mx-auto" style="width: 60px; height: 3px; background: #27ae60; border: none; opacity: 1;">
            </div>
            
            <div class="fitness-grid">
                <div class="fitness-item-card">
                    <i class="fas fa-calendar-check"></i>
                    <h5 class="fw-bold">Period Tracker</h5>
                    <p class="small text-muted">Intelligent cycle tracking for hormonal wellness.</p>
                    <a href="#" class="btn btn-sm btn-outline-success rounded-pill px-4 mt-2">Track Now</a>
                </div>
                <div class="fitness-item-card" onclick="window.open('https://www.artofliving.org/in-en/search/course', '_blank')">
                    <i class="fas fa-spa"></i>
                    <h5 class="fw-bold">Yoga Sessions</h5>
                    <p class="small text-muted">Join live courses for meditation and flexibility.</p>
                    <span class="btn btn-sm btn-outline-success rounded-pill px-4 mt-2">View Courses</span>
                </div>
                <div class="fitness-item-card">
                    <i class="fas fa-apple-alt"></i>
                    <h5 class="fw-bold">Diet Plans</h5>
                    <p class="small text-muted">Personalized recipes based on your BMI score.</p>
                    <a href="#" class="btn btn-sm btn-outline-success rounded-pill px-4 mt-2">Get Plans</a>
                </div>
            </div>
        </div>
        
        <div class="container py-0">
		    <div class="text-center mb-5">
		        <h2 class="fw-bold">The <span class="text-success">Fitness-Food</span> Connection</h2>
		        <p class="text-muted">Fuel your movement with real-time nutritional synchronization.</p>
		    </div>
		
		    <!-- Fitness Journey Row -->
		    <div class="row align-items-stretch">
		        <!-- Pre-Workout Section -->
		        <div class="col-md-6 mb-4">
		            <div class="fitness-sync-card">
		                <div class="sync-header bg-dark text-white">
		                    <span><i class="fas fa-bolt text-warning me-2"></i>PRE-WORKOUT FUEL</span>
		                </div>
		                <div class="sync-body">
		                    <img src="https://images.unsplash.com/photo-1543332164-6e82f355badc?auto=format&fit=crop&w=500&q=80" class="sync-img" alt="Pre-Workout">
		                    <h5 class="fw-bold mt-3">Complex Carbs for Energy</h5>
		                    <p class="small text-muted">Eat 30-60 mins before Yoga or Gym. Focus on glucose for sustained energy during your flow.</p>
		                    <ul class="sync-list">
		                        <li><i class="fas fa-check text-success"></i> Oatmeal with Banana</li>
		                        <li><i class="fas fa-check text-success"></i> Peanut Butter Toast</li>
		                    </ul>
		                    <a href="SearchRecipe?ingredients=Oats,Banana" class="btn btn-dark btn-sm w-100 rounded-pill">Get Recipes</a>
		                </div>
		            </div>
		        </div>
		
		        <!-- Post-Workout Section -->
		        <div class="col-md-6 mb-4">
		            <div class="fitness-sync-card">
		                <div class="sync-header bg-success text-white">
		                    <span><i class="fas fa-recycled me-2"></i>POST-WORKOUT REPAIR</span>
		                </div>
		                <div class="sync-body">
		                    <img src="https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80" class="sync-img" alt="Post-Workout">
		                    <h5 class="fw-bold mt-3">High Protein for Recovery</h5>
		                    <p class="small text-muted">Eat within 45 mins of exercise. Protein is critical to repair muscle fibers stretched during Yoga.</p>
		                    <ul class="sync-list">
		                        <li><i class="fas fa-check text-success"></i> Paneer / Tofu Scramble</li>
		                        <li><i class="fas fa-check text-success"></i> Protein Smoothie Bowl</li>
		                    </ul>
		                    <a href="SearchRecipe?ingredients=Paneer,Protein" class="btn btn-success btn-sm w-100 rounded-pill">Get Recipes</a>
		                </div>
		            </div>
		        </div>
		    </div>
		</div>
    </main>

    <footer>
        <div class="container">
            <h3 class="fw-bold">CookSmart.</h3>
            <p class="opacity-50 mt-3 mb-4">Precision nutrition meets mindful living. Share the health, share the recipes.</p>
            <div class="d-flex justify-content-center gap-4 mb-4">
                <a href="#" class="text-white"><i class="fab fa-instagram fa-lg"></i></a>
                <a href="#" class="text-white"><i class="fab fa-facebook fa-lg"></i></a>
                <a href="#" class="text-white"><i class="fab fa-twitter fa-lg"></i></a>
            </div>
            <p class="small opacity-50">&copy; 2025-26 CookSmart Framework | All Rights Reserved.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>