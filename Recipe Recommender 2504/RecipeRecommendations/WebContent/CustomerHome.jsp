<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CookSmart | Personalized Kitchen</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #fbfbfb; color: #2d3436; margin: 0; padding: 0; }
        .navbar { background: #1a1a1a !important; padding: 15px 0; border-bottom: 3px solid #27ae60; box-shadow: 0 4px 15px rgba(0,0,0,0.2); }
        .navbar-brand span { font-weight: 700; color: #27ae60; font-size: 1.5rem; letter-spacing: -1px; }
        .nav-link { color: #fff !important; font-weight: 500; margin: 0 10px; transition: 0.3s; }
        .nav-link:hover { color: #27ae60 !important; transform: translateY(-2px); }
        .welcome-hero { background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), url('https://images.unsplash.com/photo-1556910103-1c02745aae4d?ixlib=rb-1.2.1&auto=format&fit=crop&w=1920&q=80'); background-size: cover; background-position: center; padding: 80px 0; color: white; text-align: center; border-radius: 0 0 50px 50px; margin-bottom: 40px; }
        .welcome-hero h1 { font-weight: 700; font-size: 3.5rem; margin-bottom: 10px; text-shadow: 0 4px 10px rgba(0,0,0,0.3); }
        .search-container-modern { background: white; padding: 10px; border-radius: 50px; display: flex; max-width: 650px; margin: 30px auto; box-shadow: 0 10px 30px rgba(0,0,0,0.1); border: 1px solid #eee; }
        .search-container-modern input { border: none; flex-grow: 1; padding: 0 25px; border-radius: 50px; outline: none; font-size: 0.95rem; }
        .btn-smart-search { background: #27ae60; color: white; border: none; padding: 12px 35px; border-radius: 50px; font-weight: 600; transition: 0.3s; }
        .btn-smart-search:hover { background: #1e8449; transform: scale(1.05); box-shadow: 0 5px 15px rgba(39, 174, 96, 0.4); }
        .carousel { border-radius: 30px; overflow: hidden; box-shadow: 0 15px 40px rgba(0,0,0,0.15); border: 4px solid white; }
        .carousel-item { height: 450px; }
        .carousel-item img { object-fit: cover; height: 100%; width: 100%; filter: brightness(0.85); }
        .section-title { font-weight: 700; position: relative; display: inline-block; margin-bottom: 40px; color: #1a1a1a; }
        .section-title::after { content: ''; width: 50%; height: 4px; background: #27ae60; position: absolute; bottom: -10px; left: 25%; border-radius: 2px; }
        .recipe-card-modern { background: white; border-radius: 20px; overflow: hidden; border: none; box-shadow: 0 10px 25px rgba(0,0,0,0.05); transition: 0.4s; margin-bottom: 30px; height: 100%; position: relative; }
        .recipe-card-modern:hover { transform: translateY(-10px); box-shadow: 0 15px 35px rgba(39, 174, 96, 0.2); }
        .recipe-img-box { height: 220px; width: 100%; overflow: hidden; position: relative; }
        .recipe-img-box img { width: 100%; height: 100%; object-fit: cover; transition: 0.5s; }
        .recipe-card-modern:hover .recipe-img-box img { transform: scale(1.1); }
        .category-badge { position: absolute; top: 15px; left: 15px; background: rgba(39, 174, 96, 0.9); color: white; padding: 5px 15px; border-radius: 50px; font-size: 0.7rem; font-weight: 700; text-transform: uppercase; z-index: 2; }
        .recipe-details { padding: 25px; }
        .btn-voice { background: transparent; border: none; color: #27ae60; font-size: 1.2rem; margin: 0 10px; transition: 0.3s; padding: 5px; cursor: pointer; }
		.btn-voice:hover { color: #1e8449; transform: scale(1.1); }
		.mic-active { color: #e74c3c !important; animation: pulse-red 1.5s infinite; }
		@keyframes pulse-red { 0% { opacity: 1; } 50% { opacity: 0.5; } 100% { opacity: 1; } }        
        .recipe-details h5 { font-weight: 700; margin-bottom: 15px; font-size: 1.1rem; }
        .nutrition-mini-tag { display: inline-block; background: #f1f2f6; color: #57606f; padding: 4px 10px; border-radius: 6px; font-size: 0.75rem; font-weight: 600; margin-right: 5px; }
        .footer { background: #1a1a1a; color: white; padding: 50px 0 20px; border-radius: 50px 50px 0 0; margin-top: 50px; }
    </style>
</head>
<body>

<%
	if(request.getParameter("login")!=null) { out.println("<script>alert('Welcome to CookSmart Dashboard!')</script>"); }
	if(request.getParameter("Done")!=null) { out.println("<script>alert('Transaction Successful!')</script>"); }
    if(request.getParameter("upload")!=null) { out.println("<script>alert('Recipe Added Successfully!')</script>"); }
%>

    <header>
        <nav class="navbar navbar-expand-lg">
            <div class="container">
                <a class="navbar-brand" href="CustomerHome.jsp">
                    <i class="fas fa-utensils me-2 text-success"></i><span>CookSmart.</span>
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
				    <ul class="navbar-nav ms-auto">
				        <li class="nav-item"><a class="nav-link active" href="CustomerHome.jsp">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="Recipe.jsp">Explore Recipes</a></li>
                        <li class="nav-item"><a class="nav-link" href="RemediesModule.jsp">Health Tips</a></li>
                        <li class="nav-item"><a class="nav-link" href="FitnessModule.jsp">Yoga & Fitness</a></li>
                        <li class="nav-item"><a class="nav-link text-danger" href="index.jsp?logout"><i class="fas fa-power-off"></i></a></li>
				    </ul>
				</div>
            </div>
        </nav>
    </header>

    <main>
        <!-- Welcome Hero -->
        <section class="welcome-hero">
            <div class="container">
                <h1>Hello, <span class="text-success"><%=session.getAttribute("name").toString()%></span></h1>
                <p>Track your nutrition and discover gourmet recipes in real-time.</p>
                
                <!-- <form action="SearchRecipe" method="get" class="search-container-modern">
                    <input type="text" name="ingredients" placeholder="What's in your fridge? (e.g. Chicken, Tomato, Kale)" required>
                    <button type="submit" class="btn-smart-search">Analyze & Cook</button>
                </form> -->
                
                <form action="SearchRecipe" method="get" class="search-container-modern">
			    <!-- ID added to input -->
			    <input type="text" id="ingredientsInput" name="ingredients" placeholder="What's in your fridge? (e.g. Chicken, Tomato, Kale)" required>
			    
			    <!-- Voice Command Button -->
			    <button type="button" class="btn-voice" onclick="startVoiceRecognition()" title="Speak Ingredients">
			        <i class="fas fa-microphone" id="mic-icon"></i>
			    </button>
			    
			    <button type="submit" class="btn-smart-search">Analyze & Cook</button>
			</form>
            </div>
        </section>

        <!-- Premium Carousel -->
        <section class="container mb-5">
            <div id="recipeCarousel" class="carousel slide" data-bs-ride="carousel">
                <div class="carousel-inner">
                    <div class="carousel-item active">
                        <img src="https://images.unsplash.com/photo-1473093226795-af9932fe5856?auto=format&fit=crop&w=1200&q=80" alt="Pasta">
                        <div class="carousel-caption d-none d-md-block">
                            <h2 class="fw-bold">Gourmet Italian Series</h2>
                            <p>Real-time Estimation: 450 Calories | 15g Protein</p>
                        </div>
                    </div>
                    <div class="carousel-item">
                        <img src="https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=1200&q=80" alt="Salad">
                        <div class="carousel-caption d-none d-md-block">
                            <h2 class="fw-bold">Organic Wellness Bowls</h2>
                            <p>Rich in Fiber & Natural Antioxidants</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Featured Grid Section -->
        <section class="container py-5 text-center">
            <h2 class="section-title">Recommended <span class="text-success">for You</span></h2>
            
            <div class="row mt-4">
                <!-- Recipe 1 -->
                <div class="col-md-4 mb-4">
                    <div class="recipe-card-modern">
                        <div class="recipe-img-box">
                            <span class="category-badge">Protein Rich</span>
                            <img src="https://images.unsplash.com/photo-1467003909585-2f8a72700288?auto=format&fit=crop&w=600&q=80" alt="Salmon">
                        </div>
                        <div class="recipe-details">
                            <h5>Honey Garlic Salmon</h5>
                            <div><span class="nutrition-mini-tag">520 kcal</span><span class="nutrition-mini-tag">Low Carb</span></div>
                        </div>
                    </div>
                </div>
                <!-- Recipe 2 -->
                <div class="col-md-4 mb-4">
                    <div class="recipe-card-modern">
                        <div class="recipe-img-box">
                            <span class="category-badge">Vegan</span>
                            <img src="https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=600&q=80" alt="Salad">
                        </div>
                        <div class="recipe-details">
                            <h5>Mediterranean Quinoa Bowl</h5>
                            <div><span class="nutrition-mini-tag">310 kcal</span><span class="nutrition-mini-tag">Gluten Free</span></div>
                        </div>
                    </div>
                </div>
                <!-- Recipe 3 -->
                <div class="col-md-4 mb-4">
                    <div class="recipe-card-modern">
                        <div class="recipe-img-box">
                            <span class="category-badge">Healthy Fats</span>
                            <img src="https://images.unsplash.com/photo-1525351484163-7529414344d8?auto=format&fit=crop&w=600&q=80" alt="Eggs">
                        </div>
                        <div class="recipe-details">
                            <h5>Avocado & Poached Eggs</h5>
                            <div><span class="nutrition-mini-tag">410 kcal</span><span class="nutrition-mini-tag">High Fiber</span></div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Row 2 -->
            <div class="row">
                <div class="col-md-4 mb-4">
                    <div class="recipe-card-modern">
                        <div class="recipe-img-box">
                            <span class="category-badge">Breakfast</span>
                            <img src="products/Toast.png" alt="Toast">
                        </div>
                        <div class="recipe-details">
                            <h5>Berry French Toast</h5>
                            <div><span class="nutrition-mini-tag">380 kcal</span><span class="nutrition-mini-tag">Vitamins</span></div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="recipe-card-modern">
                        <div class="recipe-img-box">
                            <span class="category-badge">Detox</span>
                            <img src="https://images.unsplash.com/photo-1540420773420-3366772f4999?auto=format&fit=crop&w=600&q=80" alt="Salad">
                        </div>
                        <div class="recipe-details">
                            <h5>Zesty Citrus Greens</h5>
                            <div><span class="nutrition-mini-tag">220 kcal</span><span class="nutrition-mini-tag">Vitamin C</span></div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="recipe-card-modern">
                        <div class="recipe-img-box">
                            <span class="category-badge">Dinner</span>
                            <img src="https://images.unsplash.com/photo-1547592166-23ac45744acd?auto=format&fit=crop&w=600&q=80" alt="Pan">
                        </div>
                        <div class="recipe-details">
                            <h5>One-Pan Roasted Roots</h5>
                            <div><span class="nutrition-mini-tag">450 kcal</span><span class="nutrition-mini-tag">Whole Foods</span></div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <footer class="footer">
        <div class="container text-center">
            <h4 class="fw-bold mb-3 text-success">CookSmart.</h4>
            <p class="opacity-50 small">Advanced Ingredient-Centric Recommendation Framework</p>
            <div class="my-4">
                <a href="#" class="text-white mx-3"><i class="fab fa-facebook-f"></i></a>
                <a href="#" class="text-white mx-3"><i class="fab fa-instagram"></i></a>
                <a href="#" class="text-white mx-3"><i class="fab fa-twitter"></i></a>
            </div>
            <hr class="opacity-25 mt-4">
            <p class="small opacity-50 m-0">© 2025-26 CookSmart - Precision Nutrition Intelligence.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
	    function startVoiceRecognition() {
	        const inputField = document.getElementById('ingredientsInput');
	        const micIcon = document.getElementById('mic-icon');
	
	        if (!('webkitSpeechRecognition' in window)) {
	            alert("Speech API not supported in this browser.");
	            return;
	        }
	
	        const recognition = new webkitSpeechRecognition();
	        recognition.lang = 'en-US';
	        
	        recognition.onstart = () => {
	            micIcon.classList.add('mic-active');
	            inputField.placeholder = "Listening for dish or ingredients...";
	        };
	
	        recognition.onresult = (event) => {
	            // Get the full sentence spoken by user
	            let transcript = event.results[0][0].transcript.toLowerCase();
	
	            // --- NLP Logic: Stopword Removal ---
	            // List of words to ignore in a cooking context
	            const stopWords = [
	                "i", "want", "recipe", "recipes", "show", "me", "find", 
	                "a", "of", "some", "the", "please", "can", "you", "for", 
	                "give", "how", "to", "make", "cook", "search", "looking"
	            ];
	
	            // 1. Remove punctuation
	            let cleanText = transcript.replace(/[.,?!]/g, "");
	            
	            // 2. Split into words
	            let words = cleanText.split(" ");
	
	            // 3. Filter out stopwords
	            let result = words.filter(word => !stopWords.includes(word));
	
	            // 4. Join the remaining keywords (The "Core Ingredients/Dish")
	            let finalKeyword = result.join(" ").trim();
	
	            // Set the value to the input box (e.g., "kheer" or "chicken tomato")
	            inputField.value = finalKeyword.charAt(0).toUpperCase() + finalKeyword.slice(1);
	        };
	
	        recognition.onerror = () => micIcon.classList.remove('mic-active');
	        recognition.onend = () => {
	            micIcon.classList.remove('mic-active');
	            inputField.placeholder = "What's in your fridge?";
	        };
	
	        recognition.start();
	    }
	</script>
</body>
</html>