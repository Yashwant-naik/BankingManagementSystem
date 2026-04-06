 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // Session security
    if (session == null || session.getAttribute("id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String name = (String) session.getAttribute("name");
    String email = (String) session.getAttribute("email");
    long phone = (Long) session.getAttribute("phone");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile | MyBank</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

<style>
body {
    font-family: 'Inter', sans-serif;
    background: #f1f5f9;
    margin: 0;
    padding-top: 70px; /* space for navbar */
    color: #000000;
}

.container {
    max-width: 500px;
    margin: 50px auto;
    background: #ffffff;
    padding: 30px;
    border-radius: 16px;
    box-shadow: 0 12px 35px rgba(0,0,0,0.1);
}

/* Title */
h2 {
    text-align: center;
    color: #1e40af; /* primary blue */
    margin-bottom: 25px;
}

/* Form labels and inputs */
label {
    display: block;
    margin-top: 15px;
    font-weight: 600;
    color: #000000; /* black */
}

input {
    width: 100%;
    padding: 10px;
    margin-top: 6px;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 14px;
    color: #000000;
}

input:focus {
    outline: none;
    border-color: #2563eb; /* accent blue */
}

/* Button */
.btn {
    margin-top: 25px;
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 30px;
    font-size: 15px;
    cursor: pointer;
    background: #1e40af;
    color: white;
    font-weight: 600;
    transition: 0.3s;
}

.btn:hover {
    background: #2563eb;
}

/* Back link */
.back {
    text-align: center;
    margin-top: 15px;
}

.back a {
    text-decoration: none;
    color: #1e40af;
    font-weight: 600;
}

.back a:hover {
    text-decoration: underline;
}
</style>
</head>

<body>

<!-- Include Navbar -->
<jsp:include page="navbar.jsp" />

<div class="container">
    <h2>Edit Profile</h2>

    <form action="EditProfileServlet" method="post">

        <label>Full Name</label>
        <input type="text" name="name" value="<%= name %>" required>

        <label>Email Address</label>
        <input type="email" name="email" value="<%= email %>" required>

        <label>Mobile Number</label>
        <input type="text" name="phone" value="<%= phone %>" required>

        <button type="submit" class="btn">Update Profile</button>
    </form>

    <div class="back">
        <a href="profile.jsp">← Back to Profile</a>
    </div>
</div>

</body>
</html>
 