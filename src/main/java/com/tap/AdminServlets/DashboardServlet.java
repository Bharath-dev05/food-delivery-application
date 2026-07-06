package com.tap.AdminServlets;

import java.io.IOException;

import com.tap.DAOImpl.OrderDAOImpl;
import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.DashboardStats;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/dashboard")
public class DashboardServlet extends HttpServlet {

	private RestaurantDAOImpl restaurantDAO;
	private OrderDAOImpl orderDAO;
	private UserDAOImpl userDAO;

	@Override
	public void init() {

		restaurantDAO = new RestaurantDAOImpl();
		orderDAO = new OrderDAOImpl();
		userDAO = new UserDAOImpl();
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		DashboardStats stats = new DashboardStats();

		stats.setTotalRestaurants(restaurantDAO.getRestaurantCount());

		stats.setTotalOrders(orderDAO.getOrderCount());

		stats.setTotalUsers(userDAO.getUserCount());

		stats.setTotalRevenue(orderDAO.getTotalRevenue());

		req.setAttribute("stats", stats);

		req.getRequestDispatcher("/admin/dashboard.jsp").forward(req, resp);
	}
}
