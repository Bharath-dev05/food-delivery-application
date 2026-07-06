package com.tap.AdminServlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImpl.OrderDAOImpl;
import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.Order;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/orders")
public class AdminOrderServlet extends HttpServlet {

	private OrderDAOImpl orderDAO;
	private UserDAOImpl userDAO;

	@Override
	public void init() {

		orderDAO = new OrderDAOImpl();
		userDAO = new UserDAOImpl();

	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		List<Order> orders = orderDAO.getAllOrders();

		List<User> deliveryAgents = userDAO.getDeliveryAgents();

		req.setAttribute("orders", orders);

		req.setAttribute("deliveryAgents", deliveryAgents);

		req.getRequestDispatcher("/admin/manage-orders.jsp").forward(req, resp);
	}
}