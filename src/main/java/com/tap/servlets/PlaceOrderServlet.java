package com.tap.servlets;

import java.io.IOException;
import java.sql.Timestamp;

import com.tap.DAOImpl.OrderDAOImpl;
import com.tap.DAOImpl.OrderItemDAOImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Order;
import com.tap.model.OrderItem;
import com.tap.model.OrderStatus;
import com.tap.model.PaymentMethod;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();

		User user = (User) session.getAttribute("loggedInUser");

		// User not logged in
		if (user == null) {

			String redirectURL = req.getRequestURI();

			if (req.getQueryString() != null) {
				redirectURL += "?" + req.getQueryString();
			}

			session.setAttribute("redirectAfterLogin", redirectURL);

			resp.sendRedirect(req.getContextPath() + "/views/login.jsp");

			return;
		}

		Integer restaurantId = (Integer) session.getAttribute("restaurantId");

		Cart cart = (Cart) session.getAttribute("cart");

		Double totalAmount = (Double) session.getAttribute("totalAmount");

		String paymentMethod = req.getParameter("paymentMethod");
		String verifiedPayment = req.getParameter("verifiedPayment");

		if ("true".equals(verifiedPayment)) {
			paymentMethod = "razorpay";
		}

		if (paymentMethod == null) {
			resp.sendRedirect(req.getContextPath() + "/views/checkout.jsp");
			return;
		}

		if (cart == null || cart.getItems().isEmpty()) {

			resp.sendRedirect(req.getContextPath() + "/views/cart.jsp");

			return;
		}

		// Create Order
		Order order = new Order();

		order.setUserId(user.getUserId());

		order.setRestaurantId(restaurantId);

		order.setOrderDate(new Timestamp(System.currentTimeMillis()));

		order.setPaymentMethod(PaymentMethod.valueOf(paymentMethod));

		order.setStatus(OrderStatus.pending);

		order.setTotalAmount(totalAmount);

		if ("razorpay".equals(paymentMethod)) {

			order.setPaymentId((String) session.getAttribute("paymentId"));

			order.setRazorpayOrderId((String) session.getAttribute("razorpayOrderId"));

			order.setPaymentStatus("success");

		} else {

			order.setPaymentStatus("pending");

		}

		OrderDAOImpl orderDAO = new OrderDAOImpl();

		int orderId = orderDAO.addOrder(order);

		// Save Order Items
		OrderItemDAOImpl orderItemDAO = new OrderItemDAOImpl();

		for (CartItem item : cart.getItems().values()) {

			OrderItem orderItem = new OrderItem();

			orderItem.setOrderId(orderId);

			orderItem.setMenuId(item.getMenuId());

			orderItem.setQuantity(item.getQuantity());

			orderItem.setItemTotal(item.getTotalPrice());

			orderItemDAO.addOrderItem(orderItem);
		}
		// Clear cart/session data
		session.removeAttribute("cart");
		session.removeAttribute("restaurantId");

		// Clear Razorpay temporary data
		session.removeAttribute("paymentMethod");
		session.removeAttribute("paymentId");
		session.removeAttribute("razorpayOrderId");

		// Data for order-success.jsp
		session.setAttribute("orderId", orderId);
		session.setAttribute("successPaymentMethod", order.getPaymentMethod().name());
		session.setAttribute("successPaymentStatus", order.getPaymentStatus());
		session.setAttribute("successOrderAmount", totalAmount);

		resp.sendRedirect(req.getContextPath() + "/views/order-success.jsp");
	}
}