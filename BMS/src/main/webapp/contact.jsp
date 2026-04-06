 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Us | MyBank</title>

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

/* Container */
.container {
    max-width: 1000px;
    margin: 50px auto;
    padding: 20px;
    display: flex;
    flex-wrap: wrap;
    gap: 30px;
    justify-content: center;
}

/* Contact Info Card */
.info-card {
    flex: 1 1 300px;
    background: #ffffff;
    border-radius: 16px;
    padding: 30px 20px;
    border: 1px solid rgba(0,0,0,0.1);
    box-shadow: 0 8px 25px rgba(0,0,0,0.08);
    text-align: center;
}

.info-card i {
    font-size: 36px;
    color: #1e40af;
    margin-bottom: 15px;
}

.info-card h3 {
    font-size: 20px;
    font-weight: 700;
    margin-bottom: 10px;
    color: #1e40af;
}

.info-card p {
    font-size: 0.95rem;
    color: #000000;
}

/* Contact Form Card */
.form-card {
    flex: 1 1 450px;
    background: #ffffff;
    border-radius: 16px;
    padding: 30px 20px;
    border: 1px solid rgba(0,0,0,0.1);
    box-shadow: 0 8px 25px rgba(0,0,0,0.08);
}

.form-card h2 {
    text-align: center;
    color: #1e40af;
    margin-bottom: 25px;
}

/* Form Styles */
.form-group {
    margin-bottom: 15px;
}

.form-group label {
    display: block;
    font-weight: 600;
    margin-bottom: 5px;
    color: #000000;
}

.form-group input,
.form-group textarea {
    width: 100%;
    padding: 10px;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 14px;
    color: #000000;
}

.form-group input:focus,
.form-group textarea:focus {
    outline: none;
    border-color: #2563eb;
}

textarea {
    resize: vertical;
    min-height: 100px;
}

.btn-submit {
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 30px;
    background: #1e40af;
    color: white;
    font-size: 15px;
    font-weight: 600;
    cursor: pointer;
    margin-top: 10px;
    transition: 0.3s;
}

.btn-submit:hover {
    background: #2563eb;
}

/* Responsive */
@media(max-width:768px){
    .container {
        flex-direction: column;
        align-items: center;
    }
}
</style>
</head>
<body>

<!-- Include Navbar -->
<jsp:include page="navbar.jsp" />

<div class="container">

    <!-- Contact Info -->
    <div class="info-card">
        <i class="fas fa-phone"></i>
        <h3>Call Us</h3>
        <p>+91 9876543210</p>
    </div>

    <div class="info-card">
        <i class="fas fa-envelope"></i>
        <h3>Email</h3>
        <p>support@mybank.com</p>
    </div>

    <div class="info-card">
        <i class="fas fa-map-marker-alt"></i>
        <h3>Branch</h3>
        <p>Bangalore Main Branch, Karnataka, India</p>
    </div>

    <!-- Contact Form -->
    <div class="form-card">
        <h2>Send a Message</h2>
        <form action="ContactServlet" method="post">
            <div class="form-group">
                <label>Your Name</label>
                <input type="text" name="name" required>
            </div>
            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="email" required>
            </div>
            <div class="form-group">
                <label>Message</label>
                <textarea name="message" required></textarea>
            </div>
            <button type="submit" class="btn-submit">Submit</button>
        </form>
    </div>

</div>

</body>
</html>
 