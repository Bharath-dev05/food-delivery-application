package com.tap.DeliveryServlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImpl.OrderDAOImpl;
import com.tap.model.Order;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/delivery/dashboard")
public class DeliveryDashboardServlet extends HttpServlet {

	private OrderDAOImpl orderDAO;

	@Override
	public void init() {
		orderDAO = new OrderDAOImpl();
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();

		User agent = (User) session.getAttribute("deliveryAgent");

		if (agent == null) {

			resp.sendRedirect(req.getContextPath() + "/delivery/delivery-login.jsp");

			return;
		}

		System.out.println("Delivery Agent ID: " + agent.getUserId());

		List<Order> orders = orderDAO.getOrdersByDeliveryAgent(agent.getUserId());

		System.out.println("Orders Found: " + orders.size());

		req.setAttribute("orders", orders);

		req.getRequestDispatcher("/delivery/delivery-dashboard.jsp").forward(req, resp);
	}
}