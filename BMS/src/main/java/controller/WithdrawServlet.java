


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
@WebServlet("/WithdrawServlet")
public class WithdrawServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		 String name=req.getParameter("name");
		 System.out.println(name);
		 String email=req.getParameter("email");
		 double balance=Double.parseDouble(req.getParameter("amount"));
		 
		 try {
			Customer b=DbLogic.WithdrawDbLogic(name, email, balance);
			System.out.println(b);
			if(b!=null) {
			    
				resp.sendRedirect("service.jsp");
			}
			else {
				resp.sendRedirect("Withdraw.jsp");
			}
		} catch (ClassNotFoundException | SQLException e) {
			 System.out.println("error while deposit");
		}
		 
	}
}