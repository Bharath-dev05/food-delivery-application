package com.tap.PaymentServlets;

import java.io.IOException;

import org.json.JSONObject;

import com.razorpay.Order;
import com.razorpay.RazorpayClient;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CreateRazorpayOrderServlet")
public class CreateRazorpayOrderServlet extends HttpServlet {

	private static final String KEY_ID = "rzp_test_T8fMbUrbvpTq82";
	private static final String KEY_SECRET = "p1cgtnZGz2N455iOxTGWPm0e";

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		resp.setContentType("application/json");

		try {

			HttpSession session = req.getSession();

			Double totalAmount = (Double) session.getAttribute("totalAmount");

			RazorpayClient client = new RazorpayClient(KEY_ID, KEY_SECRET);

			JSONObject options = new JSONObject();

			// Razorpay expects amount in paise
			options.put("amount", (int) (totalAmount * 100));

			options.put("currency", "INR");

			options.put("receipt", "receipt_" + System.currentTimeMillis());

			Order order = client.orders.create(options);

			resp.getWriter().write(order.toString());

		} catch (Exception e) {

			e.printStackTrace();

			JSONObject error = new JSONObject();
			error.put("success", false);
			error.put("message", e.getMessage());

			resp.getWriter().write(error.toString());
		}
	}
}