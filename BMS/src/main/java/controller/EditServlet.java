package controller;

import java.io.IOException;

import DAO.DbLogic;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/EditProfileServlet")
public class EditServlet extends HttpServlet {

	 @Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		 HttpSession session = req.getSession();
			int id = (Integer) session.getAttribute("id");
		 String name=req.getParameter("name");
		 String email=req.getParameter("email");
		 long phone=   Long.parseLong( req.getParameter("phone"));
		 DbLogic dblogic =new DbLogic();
		boolean b= dblogic.edit(id, name, email, phone);
		if (b) {
			resp.sendRedirect("login.jsp");
		}
		else {
			resp.sendRedirect("edit.jsp");
		}
		System.out.println(id);
		 
	}
}
