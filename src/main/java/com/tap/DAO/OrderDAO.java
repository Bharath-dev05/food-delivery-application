package com.tap.DAO;

import java.util.List;

import com.tap.model.Order;
import com.tap.model.OrderStatus;

public interface OrderDAO {

	int addOrder(Order order);

	Order getOrder(int orderId);

	List<Order> getAllOrders();

	List<Order> getOrdersByUserId(int UserId);

	void updateOrder(Order order);

	void deleteOrder(int orderId);

	int getOrderCount();

	double getTotalRevenue();

	void assignDeliveryAgent(int orderId, int deliveryAgentId);

	List<Order> getOrdersByDeliveryAgent(int deliveryAgentId);

	void updateOrderStatus(int orderId, OrderStatus status);

}
