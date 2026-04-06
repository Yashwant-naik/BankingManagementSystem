 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>MyBank | Home</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
:root {
    --primary: #1e40af; /* classic navy blue */
    --accent: #2563eb;  /* softer blue accent */
    --glass: rgba(255, 255, 255, 0.1);
    --border: rgba(0,0,0,0.1);
    --text-main: #1f2937; /* dark gray/black text */
    --text-muted: #4b5563; /* gray for secondary text */
}

/* ---------- Body ---------- */
* { margin:0; padding:0; box-sizing:border-box; }

body {
    font-family: 'Inter', sans-serif;
    color: var(--text-main);
    line-height: 1.6;
    background: #f1f5f9; /* light gray background */
    padding-top: 70px; /* for fixed navbar */
}

/* ---------- Container ---------- */
.container {
    max-width: 1200px;
    margin: 120px auto 70px; /* space for fixed navbar */
    padding: 0 20px;
}

/* ---------- Hero ---------- */
.hero {
    background: #ffffff; /* white card */
    border-radius: 16px;
    padding: 50px 40px;
    text-align: center;
    border: 1px solid var(--border);
    box-shadow: 0 10px 30px rgba(0,0,0,0.1);
    margin-bottom: 50px;
}

.hero h1 {
    font-size: 36px;
    font-weight: 800;
    margin-bottom: 16px;
    color: var(--primary);
}

.hero p {
    font-size: 1.05rem;
    color: #000000; /* hero paragraph black */
    margin-bottom: 30px;
}

.hero .cta-btn {
    display: inline-block;
    padding: 14px 36px;
    margin: 8px;
    border-radius: 40px;
    background: var(--primary);
    color: #ffffff;
    font-weight: 700;
    text-decoration: none;
    transition: 0.3s ease;
}

.hero .cta-btn:hover {
    background: var(--accent);
    transform: translateY(-3px);
}

/* Secondary button style */
.hero .cta-btn.secondary {
    background: transparent;
    color: var(--primary);
    border: 2px solid var(--primary);
}

.hero .cta-btn.secondary:hover {
    background: var(--primary);
    color: #fff;
}

/* ---------- Features ---------- */
.features {
    display: grid;
    grid-template-columns: repeat(4, 1fr); /* 4 cards in a row */
    gap: 30px;
}

.feature-card {
    background: #ffffff; /* white cards */
    border-radius: 16px;
    padding: 30px 20px;
    text-align: center;
    border: 1px solid var(--border);
    box-shadow: 0 8px 25px rgba(0,0,0,0.08);
    transition: all 0.3s ease;
}

.feature-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 35px rgba(0,0,0,0.12);
}

.feature-card i {
    font-size: 36px;
    color: var(--primary);
    margin-bottom: 15px;
}

.feature-card h3 {
    font-size: 20px;
    font-weight: 700;
    margin-bottom: 10px;
    color: var(--primary);
}

.feature-card p {
    font-size: 0.95rem;
    color: #000000; /* feature card paragraphs black */
    margin-bottom: 12px;
}

.feature-card a {
    font-weight: 600;
    color: var(--accent);
    text-decoration: none;
}

.feature-card a:hover {
    text-decoration: underline;
}

/* Footer space */
footer { margin-top: 80px; }

/* Responsive */
@media(max-width:1024px){
    .features {
        grid-template-columns: repeat(2, 1fr); /* 2 cards per row on tablet */
    }
}

@media(max-width:768px){
    .hero h1 { font-size: 28px; }
    .hero p { font-size: 1rem; }
    .features {
        grid-template-columns: 1fr; /* 1 card per row on mobile */
    }
}
</style>
</head>

<body>

<!-- Include Navbar -->
<jsp:include page="navbar.jsp" />

<!-- Main Container -->
<div class="container">

    <!-- Hero Section -->
    <section class="hero">
        <h1>Welcome to MyBank</h1>
        <p>Fast, secure, and modern banking at your fingertips. Manage your finances with ease and confidence.</p>
        <a href="service.jsp" class="cta-btn">Explore Services</a>
        <a href="about.jsp" class="cta-btn secondary">Learn More</a>
    </section>

    <!-- Features Section -->
    <section class="features">

        <div class="feature-card">
            <i class="fas fa-wallet" aria-label="Wallet Icon"></i>
            <h3>How We Work</h3>
            <p>Seamless account management, instant transfers, and transparent banking.</p>
            <a href="service.jsp">Discover More →</a>
        </div>

        <div class="feature-card">
            <i class="fas fa-lightbulb" aria-label="Lightbulb Icon"></i>
            <h3>Our Goals</h3>
            <p>Empowering users with secure, smart, and reliable financial services.</p>
            <a href="about.jsp">Read More →</a>
        </div>

        <div class="feature-card">
            <i class="fas fa-shield-alt" aria-label="Shield Icon"></i>
            <h3>Security Focused</h3>
            <p>Advanced encryption and real-time fraud protection.</p>
            <a href="service.jsp">Learn About Security →</a>
        </div>

        <div class="feature-card">
            <i class="fas fa-headset" aria-label="Headset Icon"></i>
            <h3>24/7 Support</h3>
            <p>Always available to help with your banking needs.</p>
            <a href="contact.jsp">Contact Us →</a>
        </div>

    </section>

</div>

<!-- Include Footer -->
<jsp:include page="footer.jsp" />

</body>
</html>
 