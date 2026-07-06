package com.tap.servlets;

import java.io.IOException;

import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {

	private UserDAOImpl userDAO;

	@Override
	public void init() {
		userDAO = new UserDAOImpl();
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession(false);

		User user = (User) session.getAttribute("loggedInUser");

		if (user == null) {

			resp.sendRedirect(req.getContextPath() + "/views/login.jsp");

			return;
		}

		user.setUserName(req.getParameter("userName"));
		user.setEmail(req.getParameter("email"));
		user.setAddress(req.getParameter("address"));
		user.setPhoneNumber(Integer.parseInt(req.getParameter("phoneNumber")));

		boolean updated = userDAO.updateUser(user);

		if (updated) {

			// Update session
			session.setAttribute("loggedInUser", user);

			resp.sendRedirect(req.getContextPath() + "/ProfileServlet");

		} else {

			req.setAttribute("error", "Unable to update profile.");

			req.getRequestDispatcher("/views/edit-profile.jsp").forward(req, resp);
		}
	}
}