package com.tap.servlets;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.tap.DAOImpl.OrderDAOImpl;
import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.model.Order;
import com.tap.model.Restaurant;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ViewOrderServlet")
public class ViewOrderServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		OrderDAOImpl orderDAOImpl = new OrderDAOImpl();

		HttpSession session = req.getSession();
		User user = (User) session.getAttribute("loggedInUser");

		if (user == null) {
			resp.sendRedirect("views/login.jsp");
			return;
		}

		int userId = user.getUserId();

		List<Order> ordersByUserId = orderDAOImpl.getOrdersByUserId(userId);

		RestaurantDAOImpl restaurantDAO = new RestaurantDAOImpl();

		Map<Integer, String> restaurantNames = new HashMap<>();

		for (Order order : ordersByUserId) {

			Restaurant restaurant = restaurantDAO.getRestaurant(order.getRestaurantId());

			if (restaurant != null) {

				restaurantNames.put(order.getOrderId(), restaurant.getName());
			}
		}

		req.setAttribute("restaurantNames", restaurantNames);
		req.setAttribute("ordersByUserId", ordersByUserId);

		req.getRequestDispatcher("/views/orders.jsp").forward(req, resp);

	}

}
