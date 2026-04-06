 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Account | MyBank</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
:root {
    --primary: #1e40af;
    --primary-soft: #2563eb;
    --bg-main: #f1f5f9;
    --surface: #ffffff;
    --text-main: #000000;
    --text-muted: #475569;
    --border: #d1d5db;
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
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    color: var(--text-main);
}

/* CONTAINER */
.signup-container {
    width: 100%;
    max-width: 1000px;
    min-height: 560px;
    display: grid;
    grid-template-columns: 1.1fr 0.9fr;
    background: var(--surface);
    border-radius: 22px;
    overflow: hidden;
    box-shadow: 0 12px 35px rgba(0,0,0,0.12);
}

/* LEFT INFO */
.signup-info {
    padding: 50px;
    background: linear-gradient(180deg, #e0e7ff, #ffffff);
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.signup-info h1 {
    font-size: 2.4rem;
    font-weight: 700;
    margin-bottom: 15px;
}

.signup-info h1 span {
    color: var(--primary);
}

.signup-info p {
    color: var(--text-muted);
    line-height: 1.7;
    margin-bottom: 28px;
}

.benefit {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 14px;
    font-size: 0.95rem;
}

.benefit i {
    color: #22c55e;
}

/* RIGHT FORM */
.signup-form-wrapper {
    padding: 50px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.form-header h2 {
    font-size: 1.7rem;
    font-weight: 700;
    margin-bottom: 6px;
}

.form-header p {
    color: var(--text-muted);
    margin-bottom: 24px;
}

/* INPUTS */
.input-group {
    display: flex;
    align-items: center;
    gap: 10px;
    border: 1px solid var(--border);
    border-radius: 10px;
    padding: 12px 14px;
    margin-bottom: 15px;
}

.input-group i {
    color: var(--text-muted);
}

.input-group input {
    border: none;
    outline: none;
    flex: 1;
    font-size: 14px;
}

.input-group:focus-within {
    border-color: var(--primary-soft);
}

/* BUTTON */
.btn-signup {
    margin-top: 10px;
    padding: 13px;
    width: 100%;
    border-radius: 30px;
    border: none;
    font-size: 15px;
    font-weight: 600;
    background: var(--primary);
    color: white;
    cursor: pointer;
    transition: 0.3s;
}

.btn-signup:hover {
    background: var(--primary-soft);
}

/* FOOTER */
.form-footer {
    margin-top: 20px;
    font-size: 13px;
    color: var(--text-muted);
}

.form-footer a {
    color: var(--primary);
    font-weight: 600;
    text-decoration: none;
}

.form-footer a:hover {
    text-decoration: underline;
}

/* RESPONSIVE */
@media (max-width: 900px) {
    .signup-container {
        grid-template-columns: 1fr;
    }
    .signup-info {
        display: none;
    }
}
</style>
</head>

<body>

<div class="signup-container">

    <!-- LEFT INFO -->
    <div class="signup-info">
        <h1>Join <span>MyBank</span></h1>
        <p>
            Open your digital banking account quickly and securely
            with our modern banking platform.
        </p>

        <div class="benefit">
            <i class="fas fa-user-shield"></i> Secure accounts
        </div>
        <div class="benefit">
            <i class="fas fa-wallet"></i> Easy money management
        </div>
        <div class="benefit">
            <i class="fas fa-chart-line"></i> Real-time tracking
        </div>
    </div>

    <!-- RIGHT FORM -->
    <div class="signup-form-wrapper">

        <div class="form-header">
            <h2>Create Account</h2>
            <p>Fill in your details</p>
        </div>

        <form action="SignupServlet" method="post">

            <div class="input-group">
                <i class="fas fa-user"></i>
                <input type="text" name="name" placeholder="Full Name" required>
            </div>

            <div class="input-group">
                <i class="fas fa-envelope"></i>
                <input type="email" name="email" placeholder="Email address" required>
            </div>

            <div class="input-group">
                <i class="fas fa-phone"></i>
                <input type="text" name="phone" placeholder="Phone number" required>
            </div>

            <div class="input-group">
                <i class="fas fa-lock"></i>
                <input type="password" name="password" placeholder="Password" required>
            </div>

            <button type="submit" class="btn-signup">
                Create Account
            </button>
        </form>

        <div class="form-footer">
            Already have an account? <a href="login.jsp">Login here</a>
        </div>

    </div>

</div>

</body>
</html>
 