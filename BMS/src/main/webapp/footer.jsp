 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<footer style="
    background: rgba(255,255,255,0.6);
    backdrop-filter: blur(20px);
    border-radius: 20px;
    padding: 50px 30px;
    text-align: center;
    font-family: 'Inter', sans-serif;
    color: #1f2937;
    margin-top: 60px;
    box-shadow: 0 25px 60px rgba(0,0,0,0.08);
">
    <div style="font-weight:700; font-size:28px; margin-bottom:25px; color:#3b82f6;">MyBank</div>

    <div style="margin-bottom:25px;">
        <a href="home.jsp" style="margin:0 15px; color:#4b5563; text-decoration:none; font-weight:500; transition:0.3s;">Home</a>
        <a href="service.jsp" style="margin:0 15px; color:#4b5563; text-decoration:none; font-weight:500; transition:0.3s;">Services</a>
        <a href="about.jsp" style="margin:0 15px; color:#4b5563; text-decoration:none; font-weight:500; transition:0.3s;">About</a>
        <a href="contact.jsp" style="margin:0 15px; color:#4b5563; text-decoration:none; font-weight:500; transition:0.3s;">Contact</a>
    </div>

    <div style="margin-bottom:25px;">
        <a href="#" style="margin:0 12px; font-size:1.4rem; background: linear-gradient(45deg,#3b82f6,#60a5fa); -webkit-background-clip:text; -webkit-text-fill-color:transparent; transition:0.3s;">
            <i class="fab fa-facebook-f"></i>
        </a>
        <a href="#" style="margin:0 12px; font-size:1.4rem; background: linear-gradient(45deg,#3b82f6,#60a5fa); -webkit-background-clip:text; -webkit-text-fill-color:transparent; transition:0.3s;">
            <i class="fab fa-twitter"></i>
        </a>
        <a href="#" style="margin:0 12px; font-size:1.4rem; background: linear-gradient(45deg,#3b82f6,#60a5fa); -webkit-background-clip:text; -webkit-text-fill-color:transparent; transition:0.3s;">
            <i class="fab fa-linkedin-in"></i>
        </a>
        <a href="#" style="margin:0 12px; font-size:1.4rem; background: linear-gradient(45deg,#3b82f6,#60a5fa); -webkit-background-clip:text; -webkit-text-fill-color:transparent; transition:0.3s;">
            <i class="fab fa-instagram"></i>
        </a>
    </div>

    <div style="font-size:0.9rem; color:#4b5563;">
        &copy; 2026 MyBank. All rights reserved. Digital banking reinvented.
    </div>
</footer>

<style>
footer a:hover { color: #2563eb; }
@media(max-width:768px){
    footer { padding: 30px 20px; }
    footer div { margin-bottom:15px; }
    footer a { margin: 0 10px; }
}
</style>
 