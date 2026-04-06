package controller;

import java.io.IOException;
import java.sql.SQLException;

import DAO.DbLogic;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/BalanceServlet")
public class BalanceServlet extends HttpServlet{
	 
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		
		try {
			double balance=DbLogic.BalanceDbLogic();
			
			if(balance>=0.0) {
				 req.setAttribute("balanced",balance);
				 req.getRequestDispatcher("balance.jsp").forward(req, resp);
				 System.out.println("huvhbn");
			}
			else {
				System.out.println("hhsjhj");
			}
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		 
	}
 }