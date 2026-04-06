package controller;

import java.io.IOException;

import com.mysql.cj.Session;

import DAO.DbLogic;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ResetPasswordServlet")
public class ResetPassword extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
		int id = (Integer) session.getAttribute("id");
		String currentPassword = req.getParameter("currentPassword");
		String newPassword = req.getParameter("newPassword");
		String confirmPassword = req.getParameter("confirmPassword");
		if (newPassword.equals(confirmPassword)) {
			DbLogic dblogic = new DbLogic();
			boolean b=dblogic.resetPassword(id, currentPassword, newPassword);
			if(b) {
				resp.sendRedirect("login.jsp");
			}
			else {
				resp.sendRedirect("resetPassword.jsp");
			}
		}
		else {
			resp.sendRedirect("resetPassword.jsp");
		}

	}
}
