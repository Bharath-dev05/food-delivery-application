
package com.tap.DeliveryServlets;

import java.io.IOException;

import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/DeliveryLoginServlet")
public class DeliveryLoginServlet extends HttpServlet {

	private UserDAOImpl userDAO;

	@Override
	public void init() {

		userDAO = new UserDAOImpl();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		User user = userDAO.validateUser(email, password);

		if (user != null && user.getRole().equalsIgnoreCase("deliveryAgent")) {

			HttpSession session = request.getSession();

			session.setAttribute("deliveryAgent", user);

			response.sendRedirect(request.getContextPath() + "/delivery/dashboard");

		} else {

			request.setAttribute("error", "Invalid Delivery Agent Credentials");

			request.getRequestDispatcher("/delivery/delivery-login.jsp").forward(request, response);

		}

	}

}
