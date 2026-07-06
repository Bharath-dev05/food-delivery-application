package com.tap.AdminServlets;

import java.io.IOException;

import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

	private UserDAOImpl userDAO;

	@Override
	public void init() {
		userDAO = new UserDAOImpl();
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String email = req.getParameter("email");
		String password = req.getParameter("password");

		User user = userDAO.validateUser(email, password);

		if (user != null && user.getRole().equalsIgnoreCase("restaurantAdmin")) {

			HttpSession session = req.getSession();
			session.setAttribute("adminUser", user);

			resp.sendRedirect(req.getContextPath() + "/admin/dashboard");

		} else {

			req.setAttribute("error", "Invalid Admin Credentials");

			req.getRequestDispatcher("/admin/admin-login.jsp").forward(req, resp);
		}
	}
}