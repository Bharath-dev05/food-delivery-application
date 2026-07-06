package com.tap.testing;

import com.tap.DAOImpl.OrderDAOImpl;
import com.tap.DAOImpl.OrderItemDAOImpl;
import com.tap.model.OrderItem;

public class OrderTesting {

	public static void main(String[] args) {

		OrderDAOImpl odaoi = new OrderDAOImpl();

//		Order order = new Order(5, 7, new Timestamp(System.currentTimeMillis()), 860.00, OrderStatus.delivered,
//				PaymentMethod.cod);
//
//		odaoi.addOrder(order);

		// System.out.println(odaoi.getOrder(6));
//
//		List<Order> allOrders = odaoi.getAllOrders();
//
//		for (Order order : allOrders) {
//			System.out.println(order);
//		}

		// update
//
//		Order order = odaoi.getOrder(5);
//		order.setPaymentMethod(PaymentMethod.creditCard);
//
//		odaoi.updateOrder(order);
//		System.out.println(odaoi.getOrder(5));

		// delete

//		odaoi.deleteOrder(9);
//
//		List<Order> allOrders1 = odaoi.getAllOrders();
//
//		for (Order order : allOrders1) {
//			System.out.println(order);
//		}

//		odaoi.assignDeliveryAgent(45, 30);

		OrderItemDAOImpl orderItemDAO = new OrderItemDAOImpl();
		OrderItem orderItem = new OrderItem();

		orderItem.setOrderId(24);

		orderItem.setMenuId(5);

		orderItem.setQuantity(3);

		orderItem.setItemTotal(478);

		orderItemDAO.addOrderItem(orderItem);
	}

}
