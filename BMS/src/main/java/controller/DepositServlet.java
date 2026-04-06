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
@WebServlet("/DepositServlet")
public class DepositServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		 String name=req.getParameter("name");
		 System.out.println(name);
		 String email=req.getParameter("email");
		 double balance=Double.parseDouble(req.getParameter("amount"));
		 
		 try {
			Customer b=DbLogic.DepositeDbLogic(name, email, balance);
			System.out.println(b);
			if(b!=null) {
			    
				resp.sendRedirect("service.jsp");
			}
			else {
				resp.sendRedirect("deposit.jsp");
			}
		} catch (ClassNotFoundException | SQLException e) {
			  e.printStackTrace();
		}
		 
	}
}