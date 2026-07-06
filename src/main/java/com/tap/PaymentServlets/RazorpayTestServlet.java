package com.tap.PaymentServlets;

import java.io.IOException;

import org.json.JSONObject;

import com.razorpay.RazorpayClient;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RazorpayTestServlet")
public class RazorpayTestServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		try {

			RazorpayClient client = new RazorpayClient("rzp_test_T8fMbUrbvpTq82", "p1cgtnZGz2N455iOxTGWPm0e");

			JSONObject json = new JSONObject();

			json.put("amount", 50000);

			json.put("currency", "INR");

			json.put("receipt", "receipt_001");

			client.orders.create(json);

			resp.getWriter().println("Razorpay Connected Successfully");

		} catch (Exception e) {

			e.printStackTrace();

			resp.getWriter().println(e.getMessage());

		}

	}
}