package com.tap.AdminServlets;

import java.io.IOException;

import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddRestaurantServlet")
public class AddRestaurantServlet extends HttpServlet {

	private RestaurantDAOImpl restaurantDAO;

	@Override
	public void init() throws ServletException {
		restaurantDAO = new RestaurantDAOImpl();
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String restaurantName = req.getParameter("name");
		String cuisineType = req.getParameter("cuisineType");
		int deliveryTime = Integer.parseInt(req.getParameter("deliveryTime"));
		String address = req.getParameter("address");
		double rating = Double.parseDouble(req.getParameter("rating"));
		boolean isActive = Boolean.parseBoolean(req.getParameter("isActive"));
		String restaurantImageURL = req.getParameter("restaurantImageURL");

		Restaurant restaurant = new Restaurant();

		restaurant.setName(restaurantName);
		restaurant.setCuisineType(cuisineType);
		restaurant.setDeliveryTime(deliveryTime);
		restaurant.setAddress(address);
		restaurant.setRating(rating);
		restaurant.setActive(isActive);
		restaurant.setRestaurantImageURL(restaurantImageURL);

		restaurantDAO.addRestaurant(restaurant);

		resp.sendRedirect(req.getContextPath() + "/admin/restaurants");

	}

}
