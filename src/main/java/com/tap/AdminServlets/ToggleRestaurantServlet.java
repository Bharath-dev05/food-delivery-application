package com.tap.AdminServlets;

import java.io.IOException;

import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.model.Restaurant;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/toggle-restaurant")
public class ToggleRestaurantServlet extends HttpServlet {

	private RestaurantDAOImpl restaurantDAO;

	@Override
	public void init() {
		restaurantDAO = new RestaurantDAOImpl();
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {

		int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));

		Restaurant restaurant = restaurantDAO.getRestaurant(restaurantId);

		restaurantDAO.updateStatus(restaurantId, !restaurant.isActive());

		resp.sendRedirect(req.getContextPath() + "/admin/restaurants");
	}
}