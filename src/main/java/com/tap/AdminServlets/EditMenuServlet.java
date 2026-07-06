package com.tap.AdminServlets;

import java.io.IOException;

import com.tap.DAOImpl.MenuDAOImpl;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/EditMenuServlet")
public class EditMenuServlet extends HttpServlet {

	private MenuDAOImpl menuDAO;

	@Override
	public void init() {
		menuDAO = new MenuDAOImpl();
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		int menuId = Integer.parseInt(req.getParameter("menuId"));

		Menu menu = menuDAO.getMenu(menuId);

		req.setAttribute("menu", menu);

		req.getRequestDispatcher("/admin/edit-menu.jsp").forward(req, resp);
	}
}