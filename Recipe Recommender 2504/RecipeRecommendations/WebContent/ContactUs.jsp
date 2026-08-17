<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CookSmart | Contact Us</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f4f7f6; color: #2d3436; margin: 0; padding: 0; }
        .navbar { background: #111 !important; padding: 15px 0; border-bottom: 3px solid #27ae60; }
        .navbar-brand span { font-weight: 700; color: #27ae60; font-size: 1.5rem; }
        .contact-container { max-width: 1000px; margin: 60px auto; background: #fff; border-radius: 30px; overflow: hidden; box-shadow: 0 20px 60px rgba(0,0,0,0.1); display: flex; flex-wrap: wrap; }
        .contact-info-side { width: 40%; background: linear-gradient(rgba(39, 174, 96, 0.9), rgba(30, 132, 73, 0.9)), url('https://images.unsplash.com/photo-1484154218962-a197022b5858?auto=format&fit=crop&w=800&q=80'); background-size: cover; background-position: center; padding: 50px; color: white; display: flex; flex-direction: column; justify-content: center; }
        .contact-form-side { width: 60%; padding: 50px; }
        .form-label { font-weight: 600; color: #27ae60; font-size: 0.9rem; }
        .form-control { border-radius: 12px; border: 1px solid #eee; background: #f9f9f9; padding: 12px; transition: 0.3s; }
        .form-control:focus { border-color: #27ae60; box-shadow: none; background: #fff; }
        .btn-send { background: #111; color: white; border: none; padding: 15px; border-radius: 12px; font-weight: 700; width: 100%; transition: 0.3s; margin-top: 10px; }
        .btn-send:hover { background: #27ae60; transform: translateY(-3px); box-shadow: 0 10px 20px rgba(39, 174, 96, 0.3); }
        footer { background: #111; color: #fff; padding: 30px 0; text-align: center; border-radius: 40px 40px 0 0; }
        @media (max-width: 768px) { .contact-info-side, .contact-form-side { width: 100%; } }
        .btn-back-contact { display: inline-flex; align-items: center; color: white !important; text-decoration: none !important; font-size: 0.85rem; font-weight: 600; padding: 8px 20px; border-radius: 50px; background: rgba(255, 255, 255, 0.15); border: 1px solid rgba(255, 255, 255, 0.3); margin-bottom: 40px; transition: 0.4s ease; backdrop-filter: blur(5px); }
		.btn-back-contact:hover { background: #ffffff !important; color: #27ae60 !important; transform: translateX(-8px); box-shadow: 0 5px 15px rgba(0,0,0,0.2); }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">
                <i class="fas fa-utensils me-2"></i><span>CookSmart.</span>
            </a>
        </div>
    </nav>

    <div class="container">
        <% if(request.getParameter("success") != null) { %>
            <div class="alert alert-success mt-4 rounded-pill text-center">Message Sent Successfully! We will contact you soon.</div>
        <% } %>

        <div class="contact-container">
            <div class="contact-info-side">
            	<a href="index.jsp" class="btn-back-contact">
			        <i class="fas fa-chevron-left me-2"></i> Back to Home
			    </a>
                <h2 class="fw-bold">Get in Touch</h2>
                <p class="opacity-75">Have questions about our nutritional framework? Our team is here to help.</p>
                <div class="mt-4">
                    <p><i class="fas fa-map-marker-alt me-3"></i> 123 Health Street, Pune</p>
                    <p><i class="fas fa-phone me-3"></i> +91 98765 43210</p>
                    <p><i class="fas fa-envelope me-3"></i> support@cooksmart.com</p>
                </div>
            </div>

            <div class="contact-form-side">
                <form action="ContactHandler" method="post">
                    <div class="mb-4">
                        <label class="form-label">Full Name</label>
                        <input type="text" name="name" class="form-control" placeholder="John Doe" required>
                    </div>
                    <div class="mb-4">
                        <label class="form-label">Email Address</label>
                        <input type="email" name="email" class="form-control" placeholder="john@example.com" required>
                    </div>
                    <div class="mb-4">
                        <label class="form-label">How can we help?</label>
                        <textarea name="message" class="form-control" rows="4" placeholder="Type your message here..." required></textarea>
                    </div>
                    <button type="submit" class="btn-send">SEND MESSAGE</button>
                </form>
            </div>
        </div>
    </div>

    <footer><p class="small opacity-50 m-0">&copy; 2025 CookSmart Framework | All Rights Reserved</p></footer>

</body>
</html>