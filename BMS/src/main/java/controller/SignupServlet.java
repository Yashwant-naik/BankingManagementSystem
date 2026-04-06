package controller;

import java.io.IOException;
import java.sql.SQLException;

import DAO.DbLogic;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
 @WebServlet("/SignupServlet")
public class SignupServlet extends HttpServlet{ 
	
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String name=req.getParameter("name");
		String email=req.getParameter("email");
		String phone=req.getParameter("phone");
		String password=req.getParameter("password");
		 try {
			boolean b=DbLogic.SignDbLogic(name, email, phone, password);
			if(b) {
				resp.sendRedirect("login.jsp");
			}
		 
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		
		
		 
	}
	
 }