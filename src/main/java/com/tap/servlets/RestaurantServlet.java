package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/restaurants")
public class RestaurantServlet extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		RestaurantDAOImpl dao = new RestaurantDAOImpl();

		List<Restaurant> restaurants = dao.getAllRestaurants();

		request.setAttribute("restaurants", restaurants);

		request.getRequestDispatcher("/views/restaurants.jsp").forward(request, response);
	}
}