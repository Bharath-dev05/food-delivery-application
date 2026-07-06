package com.tap.PaymentServlets;

import java.io.IOException;

import org.json.JSONObject;

import com.razorpay.Utils;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/VerifyPaymentServlet")
public class VerifyPaymentServlet extends HttpServlet {

	private static final String KEY_SECRET = "p1cgtnZGz2N455iOxTGWPm0e";

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String razorpayOrderId = req.getParameter("razorpay_order_id");

		String razorpayPaymentId = req.getParameter("razorpay_payment_id");

		String razorpaySignature = req.getParameter("razorpay_signature");

		try {

			JSONObject options = new JSONObject();

			options.put("razorpay_order_id", razorpayOrderId);
			options.put("razorpay_payment_id", razorpayPaymentId);
			options.put("razorpay_signature", razorpaySignature);

			boolean verified = Utils.verifyPaymentSignature(options, KEY_SECRET);

			if (verified) {

				HttpSession session = req.getSession();

				session.setAttribute("paymentId", razorpayPaymentId);
				session.setAttribute("razorpayOrderId", razorpayOrderId);

				resp.getWriter().write("SUCCESS");

			} else {

				resp.getWriter().write("FAILED");

			}

		} catch (Exception e) {

			e.printStackTrace();

			resp.getWriter().write("FAILED");

		}

	}
}
