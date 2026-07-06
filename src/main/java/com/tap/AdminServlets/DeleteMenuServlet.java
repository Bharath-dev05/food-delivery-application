package com.tap.AdminServlets;



import java.io.IOException;

import com.tap.DAOImpl.MenuDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteMenuServlet")
public class DeleteMenuServlet extends HttpServlet {

    private MenuDAOImpl menuDAO;

    @Override
    public void init() throws ServletException {
        menuDAO = new MenuDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        int menuId =
                Integer.parseInt(req.getParameter("menuId"));

        int restaurantId =
                Integer.parseInt(req.getParameter("restaurantId"));

        menuDAO.deleteMenu(menuId);

        resp.sendRedirect(
                req.getContextPath()
                + "/admin/menu?restaurantId="
                + restaurantId);
    }
}