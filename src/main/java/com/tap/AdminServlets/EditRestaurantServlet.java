package com.tap.AdminServlets;

import java.io.IOException;

import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/EditRestaurantServlet")
public class EditRestaurantServlet extends HttpServlet {

	private RestaurantDAOImpl restaurantDAO;

	@Override
	public void init() {
		restaurantDAO = new RestaurantDAOImpl();
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));

		Restaurant restaurant = restaurantDAO.getRestaurant(restaurantId);

		req.setAttribute("restaurant", restaurant);

		req.getRequestDispatcher("/admin/edit-restaurant.jsp").forward(req, resp);
	}
}