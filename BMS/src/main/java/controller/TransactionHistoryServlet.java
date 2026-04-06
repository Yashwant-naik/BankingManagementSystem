package controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import DAO.DbLogic;
import DTO.Transaction;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/TransactionHistoryServlet")
public class TransactionHistoryServlet extends HttpServlet {

	 @Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		 try {
			List<Transaction> transactions=DbLogic.FetchTransaction();
			
			HttpSession hs=req.getSession(false);
			hs.setAttribute("transactions", transactions);
			resp.sendRedirect("transactionHistory.jsp");
		 } catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		 }
	}
}
