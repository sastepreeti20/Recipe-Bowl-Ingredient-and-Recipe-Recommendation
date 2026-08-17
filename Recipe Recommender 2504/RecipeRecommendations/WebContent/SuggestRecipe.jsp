<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
		.form-control-modal { border: 1px solid #eee; background: #f9f9f9; border-radius: 10px; padding: 12px; width: 100%; outline: none; }
		.form-control-modal:focus { border-color: #27ae60; background: #fff; }
		.action-icon { width: 34px; height: 34px; border-radius: 50%; display: flex; align-items: center; justify-content: center; text-decoration: none; transition: 0.3s; font-size: 0.85rem; }
		.edit-bg { background: #e8f6ef; color: #27ae60; }
		.edit-bg:hover { background: #27ae60; color: #fff; }
		.delete-bg { background: #fff0f0; color: #eb4d4b; }
		.delete-bg:hover { background: #eb4d4b; color: #fff; }
		.modal-backdrop { opacity: 0.5 !important; }
		
        body { font-family: sans-serif; }
        .meal-container { display: flex; flex-wrap: wrap; justify-content: space-around; }
        .meal-item { width: 300px; margin: 10px; border: 1px solid #ccc; padding: 10px; text-align: center; }
        .meal-img img { max-width: 100%; height: auto; }
        .mic-active { color: #fff !important; background-color: #e74c3c !important; animation: pulse-mic 1s infinite; }
		@keyframes pulse-mic { 0% { transform: scale(1); opacity: 1; } 50% { transform: scale(1.1); opacity: 0.7; } 100% { transform: scale(1); opacity: 1; } }
    </style>
</head>
<body>
<%
    if(request.getParameter("Insert")!=null) {
        out.println("<script>alert('Feedback Added Successful...!')</script>");
    }
	if(request.getParameter("deleted")!=null) {
	    out.println("<script>alert('Recipe Removed Successful...!')</script>");
	}
	if(request.getParameter("updated")!=null) {
	    out.println("<script>alert('Recipe Updated Successful...!')</script>");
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
                    <span class="text-danger" style="font-style:italic"><%= (session.getAttribute("name") != null) ? session.getAttribute("name").toString() : "Guest" %></span>
                    to CookSmart
                </h1>
                <hr class="w-20 mx-auto" style="border-top: 3px solid #007bff;">
                
                <form action="SearchRecipe" method="get" class="text-center mt-4">
				    <div class="input-group w-50 mx-auto shadow-sm" style="border-radius: 50px; overflow: hidden; border: 1px solid #ddd;">
				        <!-- Input Field -->
				        <input type="text" id="voiceInput" name="ingredients" placeholder="Speak ingredients (e.g. Chicken, Rice)" class="form-control border-0" style="padding-left: 25px; height: 50px;" required>
				        
				        <!-- Voice Button -->
				        <button type="button" class="btn btn-light border-0" onclick="startCookingVoice()" style="background: #fff; color: #27ae60; padding-right: 20px;">
				            <i class="fas fa-microphone" id="mic-icon"></i>
				        </button>
				    </div>
				    
				    <button type="submit" class="btn btn-dark mt-3 rounded-pill px-5 shadow" style="height: 45px; font-weight: 600;">
				        <i class="fas fa-bolt me-2 text-warning"></i>Analyze & Search
				    </button>
				</form>
            </div>
        </div>
        <section>
            <div class="container">
                <div id="recipeCarousel" class="carousel slide" data-bs-ride="carousel">
                    <div class="carousel-inner">

                    <h1 align="center" class="text-warning">Available Recipes...</h1>
					<div align="center">
				    
					<div class="product-container">
    <%
        Connection con = ConnectionProvider.getConnection();
        PreparedStatement ps = con.prepareStatement("select * from recipes");
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            String file_name = rs.getString("file_name");
            String r_id = rs.getString("id"); // Store ID in a local variable
    %>
    <div class="product-card">
        <img src="products/<%=file_name%>" alt="<%=rs.getString("recipename")%>" class="product-image">
        <div class="product-details">
            <h3 class="product-title"><%=rs.getString("recipename")%></h3>
            <h3 class="product-title"><%=rs.getString("category")%></h3>
            <p class="product-description">Time: <%=rs.getString("rtime")%>Min.</p>
            
            <div class="product-actions">
                <div class="d-flex align-items-center justify-content-center gap-2 mb-3">
                    <!-- EDIT ICON -->
                    <a href="javascript:void(0)" class="action-icon edit-bg" data-bs-toggle="modal" data-bs-target="#editModal<%= r_id %>">
                        <i class="fas fa-pencil-alt"></i>
                    </a>
                    
                    <!-- DELETE ICON -->
                    <a href="DeleteRecipe?id=<%= r_id %>" class="action-icon delete-bg" onclick="return confirm('Delete this recipe?');">
                        <i class="fas fa-trash"></i>
                    </a>
            
                    <a href="InDetailRecipe.jsp?recipe_id=<%= r_id %>" class="btn btn-dark btn-sm rounded-pill px-3">View Details</a>
                </div>
            </div>
        </div>
    </div>
    
    <!-- EDIT MODAL (NOW INSIDE THE LOOP) -->
    <div class="modal fade" id="editModal<%= r_id %>" tabindex="-1" aria-hidden="true">
      <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content" style="border-radius: 20px; border: none; text-align: left;">
          <div class="modal-header border-0">
            <h5 class="modal-title fw-bold">Update Recipe</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
          </div>
          <form action="UpdateRecipe" method="post">
              <input type="hidden" name="id" value="<%= r_id %>">
              <div class="modal-body">
                <div class="mb-3">
                    <label class="small fw-bold text-muted">Recipe Name</label>
                    <input type="text" name="recipename" class="form-control" value="<%= rs.getString("recipename") %>" required>
                </div>
                <div class="mb-3">
                    <label class="small fw-bold text-muted">Category</label>
                    <input type="text" name="category" class="form-control" value="<%= rs.getString("category") %>" required>
                </div>
                <div class="mb-3">
                    <label class="small fw-bold text-muted">Cooking Time (Mins)</label>
                    <input type="number" name="rtime" class="form-control" value="<%= rs.getString("rtime") %>" required>
                </div>
              </div>
              <div class="modal-footer border-0">
                <button type="submit" class="btn btn-success w-100 rounded-pill fw-bold">Save Changes</button>
              </div>
          </form>
        </div>
      </div>
    </div>

    <% 
        } // End of While Loop
    %>
</div>

    <!-- Footer -->
    <footer>
        <p class="text-white ">© 2025-26 CookSmart - <span class="hand-drawn">Share the Love, Share the Recipes!</span></p>
    </footer>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	<script>
		function startCookingVoice() {
		    const inputField = document.getElementById('voiceInput');
		    const micIcon = document.getElementById('mic-icon');
		    const micBtn = micIcon.parentElement;
		
		    if (!('webkitSpeechRecognition' in window)) {
		        alert("Voice search is not supported in this browser. Please use Chrome.");
		        return;
		    }
		
		    const recognition = new webkitSpeechRecognition();
		    recognition.lang = 'en-US';
		    recognition.interimResults = false;
		
		    recognition.onstart = () => {
		        micBtn.classList.add('mic-active');
		        inputField.placeholder = "Listening for ingredients...";
		    };
		
		    recognition.onresult = (event) => {
		        let transcript = event.results[0][0].transcript.toLowerCase();
		        
		        // --- NLP: Stopword Removal Logic ---
		        const stopWords = [
		            "i", "want", "recipe", "recipes", "show", "me", "find", "the",
		            "a", "of", "some", "please", "can", "you", "for", "give", 
		            "how", "to", "make", "cook", "search", "looking", "delicious"
		        ];
		
		        // 1. Remove punctuation
		        // 2. Split into words
		        // 3. Filter words that are NOT in the stopWords list
		        let filteredWords = transcript.replace(/[.,?!]/g, "").split(" ").filter(word => !stopWords.includes(word));
		        
		        // 4. Join and Capitalize first letter
		        let finalOutput = filteredWords.join(" ").trim();
		        inputField.value = finalOutput.charAt(0).toUpperCase() + finalOutput.slice(1);
		    };
		
		    recognition.onerror = () => { micBtn.classList.remove('mic-active'); };
		    recognition.onend = () => { 
		        micBtn.classList.remove('mic-active'); 
		        inputField.placeholder = "Speak ingredients (e.g. Chicken, Rice)";
		    };
		
		    recognition.start();
		}
		</script>
</body>
</html>