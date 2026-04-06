package controller;

import java.io.IOException;
import java.sql.SQLException;

import DAO.DbLogic;
import DTO.Customer;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
 @WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		 String email=req.getParameter("email");
		 String password=req.getParameter("password");
		 try {
			Customer b=DbLogic.LoginDbLogic(email, password);
			
			if(b!=null) {
				  HttpSession hs=req.getSession();
				  hs.setAttribute("id", b.getId());
				   hs.setAttribute("name", b.getName());
				   hs.setAttribute("email", b.getEmail());
				   hs.setAttribute("phone", b.getPhone());
				 
				   hs.setAttribute("balance", b.getBalance());
				  resp.sendRedirect("home.jsp");
			}
			else {
				  resp.sendRedirect("login.jsp");
			}
		} catch (ClassNotFoundException | SQLException e) {
			 
			 System.out.println("exception while logging in");
		}
	}
	
	
	
}