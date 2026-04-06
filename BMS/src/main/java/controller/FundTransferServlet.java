package controller;

import java.io.IOException;
import java.sql.SQLException;

import DAO.DbLogic;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

 @WebServlet("/FundTransferServlet")
public class FundTransferServlet extends HttpServlet{

	 @Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		 String name=req.getParameter("name");
		 String email=req.getParameter("email");
		 String remail=req.getParameter("Rmail");
		double amount=Double.parseDouble(req.getParameter("amount"));
		String Remail=remail.trim();
		
		try {
			boolean b=DbLogic.TransferDbLogic(name, email, Remail, amount);
			if(b) {
				resp.sendRedirect("service.jsp");
			}
			else {
				resp.sendRedirect("transfer.jsp");
			}
			
		} catch (ClassNotFoundException | SQLException e) {
			 
			e.printStackTrace();
		}
	}

}
