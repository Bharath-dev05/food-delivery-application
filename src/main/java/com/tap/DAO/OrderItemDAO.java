package com.tap.DAO;

import java.util.List;

import com.tap.model.OrderItem;

public interface OrderItemDAO {

	void addOrderItem(OrderItem orderItem);

	OrderItem getOrderItem(int orderItemId);

	List<OrderItem> getAllOrderItems();

	void updateOrderItem(OrderItem orderItem);

	void deleteOrderItem(int orderItemId);

	List<OrderItem> getOrderItems(int orderId);
}