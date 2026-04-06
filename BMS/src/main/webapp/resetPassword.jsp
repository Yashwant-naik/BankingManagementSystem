 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reset Password | MyBank</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

<style>
body {
    margin: 0;
    font-family: 'Inter', sans-serif;
    background: #f1f5f9;
    color: #000;
}

/* Wrapper to handle navbar spacing */
.page-wrapper {
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding-top: 80px; /* space for navbar */
}

/* Reset Card */
.reset-container {
    width: 380px;
    background: #ffffff;
    border-radius: 16px;
    box-shadow: 0 12px 35px rgba(0,0,0,0.1);
    padding: 30px;
}

/* Title */
.reset-container h2 {
    text-align: center;
    color: #1e40af;
    margin-bottom: 25px;
}

/* Form */
.form-group {
    margin-bottom: 15px;
}

.form-group label {
    font-size: 14px;
    font-weight: 600;
    color: #000000;
}

.form-group input {
    width: 100%;
    padding: 10px;
    margin-top: 6px;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 14px;
}

.form-group input:focus {
    outline: none;
    border-color: #2563eb;
}

/* Button */
.btn-reset {
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 30px;
    background: #1e40af;
    color: #ffffff;
    font-size: 15px;
    font-weight: 600;
    cursor: pointer;
    margin-top: 10px;
    transition: 0.3s;
}

.btn-reset:hover {
    background: #2563eb;
}

/* Back link */
.links {
    text-align: center;
    margin-top: 15px;
}

.links a {
    color: #1e40af;
    text-decoration: none;
    font-size: 13px;
    font-weight: 600;
}

.links a:hover {
    text-decoration: underline;
}
</style>
</head>

<body>

<!-- Include Navbar -->
<jsp:include page="navbar.jsp" />

<div class="page-wrapper">
    <div class="reset-container">
        <h2>Reset Password</h2>

        <form action="ResetPasswordServlet" method="post">
            <div class="form-group">
                <label>Current Password</label>
                <input type="password" name="currentPassword" required>
            </div>

            <div class="form-group">
                <label>New Password</label>
                <input type="password" name="newPassword" required>
            </div>

            <div class="form-group">
                <label>Confirm New Password</label>
                <input type="password" name="confirmPassword" required>
            </div>

            <button type="submit" class="btn-reset">Update Password</button>
        </form>

        <div class="links">
            <a href="profile.jsp">← Back to Profile</a>
        </div>
    </div>
</div>

</body>
</html>
 