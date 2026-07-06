package com.tap.servlets;

import java.io.IOException;

import com.tap.DAOImpl.MenuDAOImpl;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/UpdateMenuServlet")
public class UpdateMenuServlet extends HttpServlet {

	private MenuDAOImpl menuDAO;

	@Override
	public void init() {
		menuDAO = new MenuDAOImpl();
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		int menuId = Integer.parseInt(req.getParameter("menuId"));

		int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));

		Menu menu = menuDAO.getMenu(menuId);

		menu.setItemName(req.getParameter("itemName"));

		menu.setDescription(req.getParameter("description"));

		menu.setCategory(req.getParameter("category"));

		menu.setPrice(Double.parseDouble(req.getParameter("price")));

		menu.setMenuImageUrl(req.getParameter("menuImageURL"));

		menu.setAvailable(req.getParameter("isAvailable") != null);

		menuDAO.updateMenu(menu);

		resp.sendRedirect(req.getContextPath() + "/admin/menu?restaurantId=" + restaurantId);
	}
}