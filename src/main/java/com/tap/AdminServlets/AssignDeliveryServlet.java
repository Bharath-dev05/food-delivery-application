package com.tap.AdminServlets;


import java.io.IOException;

import com.tap.DAOImpl.OrderDAOImpl;
import com.tap.model.OrderStatus;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AssignDeliveryServlet")
public class AssignDeliveryServlet extends HttpServlet {

    private OrderDAOImpl orderDAO;

    @Override
    public void init() {
        orderDAO = new OrderDAOImpl();
    }

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        int orderId =
                Integer.parseInt(req.getParameter("orderId"));

        int deliveryAgentId =
                Integer.parseInt(req.getParameter("deliveryAgentId"));

        orderDAO.assignDeliveryAgent(orderId, deliveryAgentId);

        resp.sendRedirect(req.getContextPath() + "/admin/orders");
    }
}
