package com.tap.DeliveryServlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImpl.OrderDAOImpl;
import com.tap.DAOImpl.OrderItemDAOImpl;
import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.Order;
import com.tap.model.OrderItem;
import com.tap.model.Restaurant;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/delivery/order-details")
public class DeliveryOrderDetailsServlet extends HttpServlet {

	private OrderDAOImpl orderDAO;
	private UserDAOImpl userDAO;
	private RestaurantDAOImpl restaurantDAO;
	private OrderItemDAOImpl orderItemDAO;

	@Override
	public void init() {

		orderDAO = new OrderDAOImpl();
		userDAO = new UserDAOImpl();
		restaurantDAO = new RestaurantDAOImpl();
		orderItemDAO = new OrderItemDAOImpl();
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		int orderId = Integer.parseInt(req.getParameter("orderId"));

		Order order = orderDAO.getOrder(orderId);

		User customer = userDAO.getUseById(order.getUserId());

		Restaurant restaurant = restaurantDAO.getRestaurant(order.getRestaurantId());

		List<OrderItem> items = orderItemDAO.getOrderItems(orderId);

		req.setAttribute("order", order);
		req.setAttribute("customer", customer);
		req.setAttribute("restaurant", restaurant);
		req.setAttribute("items", items);

		req.getRequestDispatcher("/delivery/delivery-order-details.jsp").forward(req, resp);
	}

}
