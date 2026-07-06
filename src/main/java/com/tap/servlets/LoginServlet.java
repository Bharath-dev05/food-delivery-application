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

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

	private UserDAOImpl userDAO;

	@Override
	public void init() throws ServletException {
		userDAO = new UserDAOImpl();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		User user = userDAO.validateUser(email, password);

		if (user != null) {

			HttpSession session = request.getSession();

			session.setAttribute("loggedInUser", user);

			String redirectAfterLogin = (String) session.getAttribute("redirectAfterLogin");

			if (redirectAfterLogin != null && !redirectAfterLogin.isEmpty()) {

				session.removeAttribute("redirectAfterLogin");

				response.sendRedirect(redirectAfterLogin);

			} else {

				response.sendRedirect(request.getContextPath() + "/views/home.jsp");
			}

		} else {

			request.setAttribute("error", "Invalid Email or Password");

			request.getRequestDispatcher("/views/login.jsp").forward(request, response);
		}
	}
}