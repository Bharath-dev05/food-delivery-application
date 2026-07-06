package com.tap.DeliveryServlets;


import java.io.IOException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/DeliveryLogoutServlet")
public class DeliveryLogoutServlet extends HttpServlet{

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException{

        HttpSession session=request.getSession();

        session.invalidate();

        response.sendRedirect(
                request.getContextPath()
                +"/delivery/delivery-login.jsp");

    }

}