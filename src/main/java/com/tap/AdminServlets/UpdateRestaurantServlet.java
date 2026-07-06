package com.tap.AdminServlets;

import java.io.IOException;

import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/UpdateRestaurantServlet")
public class UpdateRestaurantServlet extends HttpServlet {

	private RestaurantDAOImpl restaurantDAO;

	@Override
	public void init() {
		restaurantDAO = new RestaurantDAOImpl();
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));

		String name = req.getParameter("name");
		String cuisineType = req.getParameter("cuisineType");

		int deliveryTime = Integer.parseInt(req.getParameter("deliveryTime"));

		String address = req.getParameter("address");

		double rating = Double.parseDouble(req.getParameter("rating"));

		String imageURL = req.getParameter("restaurantImageURL");

		Restaurant restaurant = new Restaurant();

		restaurant.setRestaurantId(restaurantId);
		restaurant.setName(name);
		restaurant.setCuisineType(cuisineType);
		restaurant.setDeliveryTime(deliveryTime);
		restaurant.setAddress(address);
		restaurant.setRating(rating);
		restaurant.setRestaurantImageURL(imageURL);

		restaurantDAO.updateRestaurant(restaurant);

		resp.sendRedirect(req.getContextPath() + "/admin/restaurants");
	}
}