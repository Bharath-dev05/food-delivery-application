package com.tap.AdminServlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/restaurants")
public class AdminRestaurantServlet extends HttpServlet {

	private RestaurantDAOImpl restaurantDAO;

	@Override
	public void init() {
		restaurantDAO = new RestaurantDAOImpl();
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		List<Restaurant> restaurants = restaurantDAO.getAllRestaurants();

		req.setAttribute("restaurants", restaurants);

		req.getRequestDispatcher("/admin/manage-restaurants.jsp").forward(req, resp);
	}
}