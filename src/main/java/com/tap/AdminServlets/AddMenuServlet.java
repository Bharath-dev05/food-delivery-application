package com.tap.AdminServlets;

import java.io.IOException;

import com.tap.DAOImpl.MenuDAOImpl;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddMenuServlet")
public class AddMenuServlet extends HttpServlet {

	private MenuDAOImpl menuDAO;

	@Override
	public void init() {
		menuDAO = new MenuDAOImpl();
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));

		String itemName = req.getParameter("itemName");

		String description = req.getParameter("description");

		double price = Double.parseDouble(req.getParameter("price"));

		String category = req.getParameter("category");

		boolean available = req.getParameter("isAvailable") != null;

		String image = req.getParameter("menuImageURL");

		Menu menu = new Menu();

		menu.setRestaurantId(restaurantId);
		menu.setItemName(itemName);
		menu.setDescription(description);
		menu.setPrice(price);
		menu.setCategory(category);
		menu.setAvailable(available);
		menu.setMenuImageUrl(image);

		menuDAO.addMenu(menu);

		resp.sendRedirect(req.getContextPath() + "/admin/menu?restaurantId=" + restaurantId);
	}
}