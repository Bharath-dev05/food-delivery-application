package com.tap.servlets;

import java.io.IOException;

import com.tap.DAOImpl.MenuDAOImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Menu;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		HttpSession session = req.getSession();
		Cart cart = (Cart) session.getAttribute("cart");
		Integer oldRestaurantId = (Integer) session.getAttribute("restaurantId");

		Integer newRestaurantId = Integer.parseInt(req.getParameter("restaurantId"));

		User user = (User) session.getAttribute("loggedInUser");

		if (user == null) {

//			String redirectURL = req.getRequestURI();
//
//			if (req.getQueryString() != null) {
//				redirectURL += "?" + req.getQueryString();
//			}
//
//			session.setAttribute("redirectAfterLogin", redirectURL);

			res.sendRedirect(req.getContextPath() + "/views/login.jsp");

			return;
		}

		if (cart == null || oldRestaurantId != newRestaurantId) {
			cart = new Cart();
			session.setAttribute("cart", cart);
			session.setAttribute("restaurantId", newRestaurantId);
		}

		String action = req.getParameter("action");

		if (action.equals("add")) {
			addItemToCart(req, cart);
		} else if (action.equalsIgnoreCase("update")) {
			updateCart(req, cart);
		} else if (action.equalsIgnoreCase("delete")) {
			removeItemFromCart(req, cart);
		}
		res.sendRedirect("views/cart.jsp");
	}

	private void addItemToCart(HttpServletRequest req, Cart cart) {
		int menuId = Integer.parseInt(req.getParameter("menuId"));
		int quantity = Integer.parseInt(req.getParameter("quantity"));

		MenuDAOImpl menuDAOImpl = new MenuDAOImpl();
		Menu menu = menuDAOImpl.getMenu(menuId);

		HttpSession session = req.getSession();
		session.setAttribute("restaurantId", menu.getRestaurantId());

		if (menu != null) {
			CartItem cartItem = new CartItem(menuId, menu.getRestaurantId(), menu.getItemName(), menu.getPrice(),
					quantity);

			Cart.addItem(cartItem);
		}

	}

//	private void removeItemFromCart(HttpServletRequest req, Cart cart) {
//		int menuId = Integer.parseInt(req.getParameter("menuId"));
//		int quantity = Integer.parseInt(req.getParameter("quantity"));
//
//		cart.updateItem(menuId, quantity);
//
//	}
//
//	private void updateCart(HttpServletRequest req, Cart cart) {
//		int menuId = Integer.parseInt(req.getParameter("menuId"));
//
//		// cart.deleteItem(menuId);
//
//	}

	private void removeItemFromCart(HttpServletRequest req, Cart cart) {
		int menuId = Integer.parseInt(req.getParameter("menuId"));
		cart.deleteItem(menuId); // Now actually deletes
	}

	private void updateCart(HttpServletRequest req, Cart cart) {
		int menuId = Integer.parseInt(req.getParameter("menuId"));
		int quantity = Integer.parseInt(req.getParameter("quantity"));
		cart.updateItem(menuId, quantity); // Now actually updates quantity
	}

}
