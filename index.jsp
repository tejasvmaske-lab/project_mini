<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lumina Library | Modern Management System</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <nav class="navbar">
        <div class="logo">
            <i class="fas fa-book-reader"></i>
            <span>Lumina Library</span>
        </div>
        <ul class="nav-links">
            <li><a href="index.jsp">Home</a></li>
            <li><a href="login.jsp" class="btn btn-primary">Login</a></li>
            <li><a href="register.jsp" class="btn btn-outline">Register</a></li>
        </ul>
    </nav>

    <main class="hero">
        <div class="glass-card" style="max-width: 800px; animation: fadeIn 1s ease-out;">
            <h1>Knowledge at your <br><span style="color: var(--primary);">Fingerprints</span></h1>
            <p>Welcome to Lumina, the next-generation library management system. Seamlessly manage books, track issues, and explore our vast collection with ease.</p>
            <div style="display: flex; gap: 1rem; justify-content: center; margin-top: 2rem;">
                <a href="login.jsp" class="btn btn-primary" style="padding: 1rem 2rem; font-size: 1.1rem;">Get Started <i class="fas fa-arrow-right"></i></a>
                <a href="#features" class="btn btn-outline" style="padding: 1rem 2rem; font-size: 1.1rem;">Learn More</a>
            </div>
        </div>
    </main>

    <style>
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</body>
</html>
