package com.tap.servlets;

import java.io.IOException;
import java.sql.Timestamp;

import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

	private UserDAOImpl userDAO;

	@Override
	public void init() {
		userDAO = new UserDAOImpl();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String userName = request.getParameter("userName");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String address = request.getParameter("address");
		String role = request.getParameter("role");
		int phoneNumber = Integer.parseInt(request.getParameter("phoneNumber"));

		Timestamp now = new Timestamp(System.currentTimeMillis());

		User user = new User();

		user.setUserName(userName);
		user.setEmail(email);
		user.setPassword(password);
		user.setPhoneNumber(phoneNumber);
		user.setAddress(address);
		user.setRole(role);
		user.setCreatedDate(now);
		user.setLastLoginDate(now);

		userDAO.addUser(user);

		response.sendRedirect(request.getContextPath() + "/views/login.jsp");
	}
}