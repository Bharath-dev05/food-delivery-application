package com.tap.AdminServlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/users")
public class ManageUsersServlet extends HttpServlet {

	private UserDAOImpl userDAO;

	@Override
	public void init() {
		userDAO = new UserDAOImpl();
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		List<User> users = userDAO.getAllUsers();

		req.setAttribute("users", users);

		req.getRequestDispatcher("/admin/manage-users.jsp").forward(req, resp);
	}
}
