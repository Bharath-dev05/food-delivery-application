package com.tap.AdminServlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImpl.OrderDAOImpl;
import com.tap.model.Order;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/user-orders")
public class UserOrdersServlet extends HttpServlet {

	private OrderDAOImpl orderDAO;

	@Override
	public void init() {
		orderDAO = new OrderDAOImpl();
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		int userId = Integer.parseInt(req.getParameter("userId"));

		List<Order> orders = orderDAO.getOrdersByUserId(userId);

		req.setAttribute("orders", orders);

		req.getRequestDispatcher("/admin/user-orders.jsp").forward(req, resp);
	}
}