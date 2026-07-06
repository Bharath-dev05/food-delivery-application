package com.tap.servlets;

import java.io.IOException;

import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession(false);

		User user = (User) session.getAttribute("loggedInUser");

		if (user == null) {

			resp.sendRedirect(req.getContextPath() + "/views/login.jsp");

			return;
		}

		req.setAttribute("user", user);

		req.getRequestDispatcher("/views/profile.jsp").forward(req, resp);
	}
}