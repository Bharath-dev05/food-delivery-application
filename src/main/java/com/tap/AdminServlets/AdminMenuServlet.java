package com.tap.AdminServlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImpl.MenuDAOImpl;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/menu")
public class AdminMenuServlet extends HttpServlet {

	private MenuDAOImpl menuDAO;

	@Override
	public void init() {
		menuDAO = new MenuDAOImpl();
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));

		List<Menu> menuItems = menuDAO.getMenuByRestaurantId(restaurantId);

		req.setAttribute("restaurantId", restaurantId);

		req.setAttribute("menuItems", menuItems);

		req.getRequestDispatcher("/admin/manage-menu.jsp").forward(req, resp);
	}
}