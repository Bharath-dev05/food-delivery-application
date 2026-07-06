package com.tap.DeliveryServlets;

import java.io.IOException;

import com.tap.DAOImpl.OrderDAOImpl;
import com.tap.model.OrderStatus;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/UpdateDeliveryStatusServlet")
public class UpdateDeliveryStatusServlet extends HttpServlet {

	private OrderDAOImpl orderDAO;

	@Override
	public void init() throws ServletException {
		orderDAO = new OrderDAOImpl();
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		int orderId = Integer.parseInt(req.getParameter("orderId"));

		String status = req.getParameter("status");

		OrderStatus orderStatus = OrderStatus.valueOf(status);

		orderDAO.updateOrderStatus(orderId, orderStatus);

		resp.sendRedirect(req.getContextPath() + "/delivery/order-details?orderId=" + orderId);
	}
}