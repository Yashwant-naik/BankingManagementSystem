 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session == null || session.getAttribute("name") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String name = (String) session.getAttribute("name");
    Integer accountNumber = (Integer) session.getAttribute("id");
    String email = (String) session.getAttribute("email");
    Long phone = (Long) session.getAttribute("phone");

    // Dummy info
    String branch = "Bangalore Main Branch";
    double balance = 12500.75;
    String accountType = "Savings";
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Profile | MyBank</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

<style>
body {
    font-family: 'Inter', sans-serif;
    background: #f1f5f9;
    margin: 0;
    padding-top: 70px; /* space for navbar */
}

/* Profile Container */
.container {
    max-width: 500px;
    margin: 50px auto;
    background: #ffffff; /* white card */
    border-radius: 16px;
    padding: 30px;
    box-shadow: 0 12px 35px rgba(0,0,0,0.1);
    color: #000000; /* All text black */
}

/* Header */
.header {
    text-align: center;
    margin-bottom: 30px;
}

.avatar {
    width: 80px;
    height: 80px;
    border-radius: 50%;
    background: #1e40af;
    color: #ffffff;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 32px;
    font-weight: 700;
    margin: 0 auto 15px auto;
}

.header h2 {
    margin: 0;
    font-size: 24px;
    font-weight: 700;
    color: #000000;
}

.header p {
    margin: 4px 0 0 0;
    font-size: 14px;
    color: #000000;
}

/* Details Section */
.details {
    margin-bottom: 30px;
}

.details .row {
    display: flex;
    justify-content: space-between;
    padding: 12px 0;
    border-bottom: 1px solid rgba(0,0,0,0.1);
}

.details .row:last-child {
    border-bottom: none;
}

.details .row span,
.details .row strong {
    color: #000000; /* black text */
    font-weight: 600;
}

/* Actions */
.actions {
    display: flex;
    justify-content: center;
    gap: 15px;
}

.actions a {
    padding: 10px 20px;
    text-decoration: none;
    border-radius: 30px;
    font-weight: 600;
    transition: 0.3s;
}

.edit {
    background: #1e40af;
    color: #fff;
}

.edit:hover {
    background: #2563eb;
}

.logout {
    background: transparent;
    border: 1px solid rgba(0,0,0,0.1);
    color: #000000;
}

.logout:hover {
    background: rgba(0,0,0,0.05);
}
</style>
</head>
<body>

<jsp:include page="navbar.jsp" />

<div class="container">

    <!-- Header -->
    <div class="header">
        <div class="avatar"><%= name.charAt(0) %></div>
        <h2><%= name %></h2>
        <p>Account Holder</p>
    </div>

    <!-- Details -->
    <div class="details">
        <div class="row">
            <span>Account No</span>
            <strong><%= accountNumber %></strong>
        </div>
        <div class="row">
            <span>Email</span>
            <strong><%= email %></strong>
        </div>
        <div class="row">
            <span>Mobile</span>
            <strong><%= phone %></strong>
        </div>
        <div class="row">
            <span>Branch</span>
            <strong><%= branch %></strong>
        </div>
        <div class="row">
            <span>Account Type</span>
            <strong><%= accountType %></strong>
        </div>
        <div class="row">
            <span>Balance</span>
            <strong>₹ <%= String.format("%.2f", balance) %></strong>
        </div>
    </div>

    <!-- Actions -->
    <div class="actions">
        <a href="edit.jsp" class="edit">Edit Profile</a>
        <a href="LogoutServlet" class="logout">Logout</a>
    </div>

</div>

</body>
</html>
 