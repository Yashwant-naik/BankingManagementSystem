 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login | MyBank</title>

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

/* MAIN CONTAINER */
.login-container {
    width: 100%;
    max-width: 900px;
    min-height: 520px;
    display: grid;
    grid-template-columns: 1.1fr 0.9fr;
    background: var(--surface);
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 12px 35px rgba(0,0,0,0.12);
}

/* LEFT INFO */
.login-info {
    padding: 50px;
    background: linear-gradient(180deg, #e0e7ff, #ffffff);
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.login-info h1 {
    font-size: 2.3rem;
    font-weight: 700;
    margin-bottom: 15px;
}

.login-info h1 span {
    color: var(--primary);
}

.login-info p {
    color: var(--text-muted);
    line-height: 1.7;
    margin-bottom: 30px;
}

.info-point {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 14px;
    font-size: 0.95rem;
}

.info-point i {
    color: #22c55e;
}

/* RIGHT FORM */
.login-form-wrapper {
    padding: 50px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.login-header h2 {
    font-size: 1.7rem;
    font-weight: 700;
    margin-bottom: 6px;
}

.login-header p {
    color: var(--text-muted);
    margin-bottom: 25px;
}

/* INPUTS */
.input-group {
    display: flex;
    align-items: center;
    gap: 10px;
    border: 1px solid var(--border);
    border-radius: 10px;
    padding: 12px 14px;
    margin-bottom: 16px;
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
.btn-login {
    margin-top: 10px;
    padding: 13px;
    width: 100%;
    border-radius: 30px;
    border: none;
    font-size: 15px;
    font-weight: 600;
    background: var(--primary);
    color: #ffffff;
    cursor: pointer;
    transition: 0.3s;
}

.btn-login:hover {
    background: var(--primary-soft);
}

/* FOOTER */
.login-footer {
    margin-top: 20px;
    font-size: 13px;
    color: var(--text-muted);
}

.login-footer a {
    color: var(--primary);
    font-weight: 600;
    text-decoration: none;
}

.login-footer a:hover {
    text-decoration: underline;
}

/* RESPONSIVE */
@media (max-width: 900px) {
    .login-container {
        grid-template-columns: 1fr;
    }
    .login-info {
        display: none;
    }
}
</style>
</head>

<body>

<%
    String name = request.getParameter("name");
    if (name == null) name = "Back";
%>

<div class="login-container">

    <!-- LEFT -->
    <div class="login-info">
        <h1>Welcome to <span>MyBank</span></h1>
        <p>
            Secure, simple, and reliable digital banking experience
            designed for your everyday needs.
        </p>

        <div class="info-point">
            <i class="fas fa-shield-alt"></i> Secure transactions
        </div>
        <div class="info-point">
            <i class="fas fa-lock"></i> Encrypted login
        </div>
        <div class="info-point">
            <i class="fas fa-bolt"></i> Fast access
        </div>
    </div>

    <!-- RIGHT -->
    <div class="login-form-wrapper">
        <div class="login-header">
            <h2>Welcome <%= name %></h2>
            <p>Login to continue</p>
        </div>

        <form action="LoginServlet" method="post">
            <div class="input-group">
                <i class="fas fa-envelope"></i>
                <input type="email" name="email" placeholder="Email address" required>
            </div>

            <div class="input-group">
                <i class="fas fa-lock"></i>
                <input type="password" name="password" placeholder="Password" required>
            </div>

            <button type="submit" class="btn-login">Login</button>
        </form>

        <div class="login-footer">
            New user? <a href="signup.jsp">Create an account</a>
        </div>
    </div>

</div>

</body>
</html>
 