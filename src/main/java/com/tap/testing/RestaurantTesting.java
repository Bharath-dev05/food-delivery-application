package com.tap.testing;

import java.util.List;

import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.model.Restaurant;

public class RestaurantTesting {

	public static void main(String[] args) {

		RestaurantDAOImpl rdaoi = new RestaurantDAOImpl();

//		 Restaurant restaurant = new Restaurant("Mani's", "South Indian", 30, "BTM",
//		 4.8, true);

		// rdaoi.addRestaurant(restaurant);

		// System.out.println(rdaoi.getRestaurant(9));

		List<Restaurant> allRestaurants = rdaoi.getAllRestaurants();
		for (Restaurant restaurant : allRestaurants) {
			System.out.println(restaurant);
		}

//		Restaurant restaurant = rdaoi.getRestaurant(4);
//		restaurant.setName("Kentucky Fried Chicken");
//		rdaoi.updateRestaurant(restaurant);
//		System.out.println(rdaoi.getRestaurant(4));
//
//		rdaoi.deleteRestaurant(8);
//		System.out.println(rdaoi.getRestaurant(8));

	}

}
