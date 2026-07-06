package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImpl.MenuDAOImpl;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));

		MenuDAOImpl dao = new MenuDAOImpl();

		List<Menu> menuItems = dao.getMenuByRestaurantId(restaurantId);

		request.setAttribute("menuItems", menuItems);

		request.getRequestDispatcher("/views/menu.jsp").forward(request, response);
	}
}