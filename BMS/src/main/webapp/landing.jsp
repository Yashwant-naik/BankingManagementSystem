 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>MyBank | Secure Digital Banking</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
:root {
    --primary: #1e40af;
    --primary-soft: #2563eb;
    --accent: #22c55e;

    --bg-main: #f1f5f9;
    --surface: #ffffff;

    --text-main: #000000;
    --text-muted: #475569;

    --border: #d1d5db;
    --shadow: rgba(0,0,0,0.12);
}

/* RESET */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Inter', sans-serif;
    background: var(--bg-main);
    color: var(--text-main);
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

/* NAVBAR */
.navbar {
    padding: 20px 80px;
    background: var(--surface);
    border-bottom: 1px solid var(--border);
    display: flex;
    align-items: center;
}

.brand {
    font-size: 1.8rem;
    font-weight: 800;
    display: flex;
    align-items: center;
    gap: 10px;
}

.brand i {
    color: var(--primary);
}

/* HERO */
.hero {
    flex: 1;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 80px 30px;
}

.hero-grid {
    max-width: 1200px;
    width: 100%;
    display: grid;
    grid-template-columns: 1.2fr 0.8fr;
    gap: 70px;
    align-items: center;
}

/* LEFT */
.hero-text h1 {
    font-size: 3.4rem;
    font-weight: 800;
    line-height: 1.15;
    margin-bottom: 25px;
}

.hero-text h1 span {
    color: var(--primary);
}

.hero-text p {
    font-size: 1.1rem;
    line-height: 1.8;
    color: var(--text-muted);
    max-width: 520px;
    margin-bottom: 40px;
}

/* CTA */
.cta {
    display: flex;
    gap: 20px;
    flex-wrap: wrap;
}

.btn {
    padding: 15px 40px;
    border-radius: 50px;
    border: none;
    font-size: 0.95rem;
    font-weight: 600;
    cursor: pointer;
    display: inline-flex;
    align-items: center;
    gap: 10px;
    transition: 0.3s;
}

/* PRIMARY */
.btn-login {
    background: var(--primary);
    color: white;
}

.btn-login:hover {
    background: var(--primary-soft);
}

/* SECONDARY */
.btn-signup {
    background: white;
    color: var(--primary);
    border: 1px solid var(--primary);
}

.btn-signup:hover {
    background: #eef2ff;
}

/* TRUST */
.trust {
    margin-top: 35px;
    display: flex;
    gap: 25px;
    flex-wrap: wrap;
    font-size: 0.85rem;
    color: var(--text-muted);
}

.trust i {
    color: var(--accent);
    margin-right: 6px;
}

/* RIGHT CARD */
.hero-card {
    background: var(--surface);
    border-radius: 22px;
    padding: 45px;
    border: 1px solid var(--border);
    box-shadow: 0 15px 40px var(--shadow);
}

.feature {
    display: flex;
    gap: 18px;
    margin-bottom: 30px;
}

.feature:last-child {
    margin-bottom: 0;
}

.feature i {
    font-size: 1.6rem;
    color: var(--primary);
}

.feature h4 {
    font-size: 1rem;
    font-weight: 700;
    margin-bottom: 6px;
}

.feature p {
    font-size: 0.9rem;
    color: var(--text-muted);
    line-height: 1.6;
}

/* FOOTER */
.footer {
    text-align: center;
    padding: 18px;
    font-size: 0.8rem;
    color: var(--text-muted);
    background: var(--surface);
    border-top: 1px solid var(--border);
}

/* RESPONSIVE */
@media (max-width: 950px) {
    .hero-grid {
        grid-template-columns: 1fr;
        text-align: center;
    }

    .hero-text p {
        margin-left: auto;
        margin-right: auto;
    }

    .cta, .trust {
        justify-content: center;
    }
}

@media (max-width: 600px) {
    .navbar {
        padding: 20px 30px;
    }

    .hero-text h1 {
        font-size: 2.5rem;
    }
}
</style>
</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="brand">
        <i class="fas fa-university"></i> MyBank
    </div>
</div>

<!-- HERO -->
<div class="hero">
    <div class="hero-grid">

        <!-- LEFT -->
        <div class="hero-text">
            <h1>Digital Banking<br><span>Built on Trust</span></h1>
            <p>
                Secure, modern banking with full transparency,
                instant access, and reliable financial control.
            </p>

            <div class="cta">
                <form action="login.jsp">
                    <button class="btn btn-login">
                        <i class="fas fa-lock"></i> Secure Login
                    </button>
                </form>

                <form action="signup.jsp">
                    <button class="btn btn-signup">
                        <i class="fas fa-user-plus"></i> Open Account
                    </button>
                </form>
            </div>

            <div class="trust">
                <div><i class="fas fa-shield-alt"></i> Bank-Grade Security</div>
                <div><i class="fas fa-bolt"></i> Real-Time Access</div>
                <div><i class="fas fa-mobile-alt"></i> Responsive Design</div>
            </div>
        </div>

        <!-- RIGHT -->
        <div class="hero-card">
            <div class="feature">
                <i class="fas fa-lock"></i>
                <div>
                    <h4>Advanced Security</h4>
                    <p>Encrypted sessions and protected transactions.</p>
                </div>
            </div>

            <div class="feature">
                <i class="fas fa-chart-line"></i>
                <div>
                    <h4>Live Insights</h4>
                    <p>Instant balance and transaction updates.</p>
                </div>
            </div>

            <div class="feature">
                <i class="fas fa-headset"></i>
                <div>
                    <h4>Reliable Platform</h4>
                    <p>High availability and stable banking services.</p>
                </div>
            </div>
        </div>

    </div>
</div>

<!-- FOOTER -->
<div class="footer">
    © 2025 MyBank • Secure Digital Banking Platform
</div>

</body>
</html>
 