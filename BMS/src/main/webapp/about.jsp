 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About Us | MyBank</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
body {
    font-family: 'Inter', sans-serif;
    background: #f1f5f9;
    margin: 0;
    padding-top: 70px; /* space for navbar */
    color: #000000;
}

.container {
    max-width: 1100px;
    margin: 50px auto;
    padding: 20px;
}

/* Hero Section */
.hero {
    background: #ffffff;
    border-radius: 16px;
    padding: 50px 40px;
    text-align: center;
    border: 1px solid rgba(0,0,0,0.1);
    box-shadow: 0 12px 35px rgba(0,0,0,0.1);
    margin-bottom: 50px;
}

.hero h1 {
    font-size: 36px;
    font-weight: 800;
    margin-bottom: 16px;
    color: #1e40af;
}

.hero p {
    font-size: 1.05rem;
    margin-bottom: 30px;
    color: #000000;
}

/* Features Section */
.features {
    display: flex;
    flex-wrap: wrap; /* wrap to next line on smaller screens */
    gap: 30px;
    justify-content: center; /* center the grid */
}

.feature-card {
    flex: 1 1 250px; /* grow/shrink, min width 250px */
    max-width: 260px; /* uniform card size */
    background: #ffffff;
    border-radius: 16px;
    padding: 30px 20px;
    text-align: center;
    border: 1px solid rgba(0,0,0,0.1);
    box-shadow: 0 8px 25px rgba(0,0,0,0.08);
    transition: all 0.3s ease;
}

.feature-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 35px rgba(0,0,0,0.12);
}

.feature-card i {
    font-size: 36px;
    color: #1e40af;
    margin-bottom: 15px;
}

.feature-card h3 {
    font-size: 20px;
    font-weight: 700;
    margin-bottom: 10px;
    color: #1e40af;
}

.feature-card p {
    font-size: 0.95rem;
    margin-bottom: 12px;
    color: #000000;
}

.feature-card a {
    font-weight: 600;
    color: #2563eb;
    text-decoration: none;
}

.feature-card a:hover {
    text-decoration: underline;
}

/* Responsive adjustments */
@media(max-width:1024px){
    .feature-card { flex: 1 1 45%; } /* 2 per row on tablet */
}

@media(max-width:768px){
    .hero h1 { font-size: 28px; }
    .hero p { font-size: 1rem; }
    .feature-card { flex: 1 1 100%; } /* 1 per row on mobile */
}
</style>
</head>

<body>

<!-- Include Navbar -->
<jsp:include page="navbar.jsp" />

<div class="container">

    <!-- Hero Section -->
    <section class="hero">
        <h1>About MyBank</h1>
        <p>At MyBank, we are committed to delivering fast, secure, and reliable banking services. 
           Our mission is to empower customers to manage their finances effortlessly and confidently.</p>
    </section>

    <!-- Features Section -->
    <section class="features">
        <div class="feature-card">
            <i class="fas fa-shield-alt"></i>
            <h3>Security</h3>
            <p>We prioritize your safety with advanced encryption and fraud protection.</p>
        </div>

        <div class="feature-card">
            <i class="fas fa-hand-holding-dollar"></i>
            <h3>Reliable Services</h3>
            <p>Bank with confidence using our transparent, dependable services.</p>
        </div>

        <div class="feature-card">
            <i class="fas fa-users"></i>
            <h3>Customer Focus</h3>
            <p>Our team is dedicated to providing excellent support, 24/7.</p>
        </div>

        <div class="feature-card">
            <i class="fas fa-lightbulb"></i>
            <h3>Innovation</h3>
            <p>We continuously innovate to make banking easier and smarter.</p>
        </div>
    </section>

</div>

</body>
</html>
 