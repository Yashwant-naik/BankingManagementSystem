 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<style>
:root {
    --primary: #3b82f6;
    --glass: rgba(255, 255, 255, 0.08);
    --border: rgba(255, 255, 255, 0.15);
    --text-main: #f8fafc;
    --text-muted: #cbd5f5;
}

/* Navbar Styling */
.navbar {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    padding: 14px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;

    background: linear-gradient(
        135deg,
        rgba(37, 99, 235, 0.35),
        rgba(15, 23, 42, 0.85)
    );
    backdrop-filter: blur(18px);
    border-bottom: 1px solid var(--border);
    box-shadow: 0 10px 40px rgba(0,0,0,0.6);
    z-index: 1000;
}

/* Logo */
.logo {
    color: var(--text-main);
    font-size: 24px;
    font-weight: 800;
    letter-spacing: 0.5px;
}

/* Nav List */
.nav-list {
    list-style: none;
    display: flex;
    margin: 0;
    padding: 0;
}

/* Nav Items */
.nav-list li {
    margin-left: 28px;
    position: relative;
}

/* Nav Links */
.nav-list a {
    text-decoration: none;
    color: var(--text-main);
    font-weight: 500;
    padding: 10px 16px;
    border-radius: 10px;
    transition: 0.3s ease;
    display: block;
}

.nav-list a:hover {
    background: rgba(255,255,255,0.12);
    color: white;
}

/* Dropdown Menu */
.dropdown-content {
    display: none;
    position: absolute;
    top: 120%;
    left: 0;
    min-width: 200px;
    background: rgba(15, 23, 42, 0.95);
    backdrop-filter: blur(16px);
    border: 1px solid var(--border);
    border-radius: 14px;
    box-shadow: 0 25px 60px rgba(0,0,0,0.7);
    overflow: hidden;
    z-index: 1100;
}

.dropdown-content a {
    color: var(--text-main);
    padding: 12px 18px;
    display: block;
}

.dropdown-content a:hover {
    background: rgba(255,255,255,0.1);
}

.dropdown:hover .dropdown-content {
    display: block;
}
</style>

<nav class="navbar">
    <% String name = (String) session.getAttribute("name"); %>

    <div class="logo">
        Welcome <%= name %>
    </div>

    <ul class="nav-list">
        <li><a href="home.jsp">Home</a></li>
        <li><a href="service.jsp">Services</a></li>

        <li class="dropdown">
            <a href="#">Profile ▾</a>
            <ul class="dropdown-content">
                <li><a href="profile.jsp">Profile</a></li>
                <li><a href="resetPassword.jsp">Reset Password</a></li>
                <li><a href="LogoutServlet">Logout</a></li>
            </ul>
        </li>

        <li><a href="about.jsp">About Us</a></li>
        <li><a href="contact.jsp">Contact Us</a></li>
    </ul>
</nav>
 