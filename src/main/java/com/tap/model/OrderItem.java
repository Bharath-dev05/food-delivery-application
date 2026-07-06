package com.tap.model;

public class OrderItem {

	int orderItemId;
	int orderId;
	int MenuId;
	int Quantity;
	double ItemTotal;

	@Override
	public String toString() {
		return "OrderItem [orderItemId=" + orderItemId + ", orderId=" + orderId + ", MenuId=" + MenuId + ", Quantity="
				+ Quantity + ", ItemTotal=" + ItemTotal + "]";
	}

	public OrderItem(int orderItemId, int orderId, int menuId, int quantity, double itemTotal) {
		super();
		this.orderItemId = orderItemId;
		this.orderId = orderId;
		MenuId = menuId;
		Quantity = quantity;
		ItemTotal = itemTotal;
	}

	public OrderItem() {

	}

	public int getOrderItemId() {
		return orderItemId;
	}

	public void setOrderItemId(int orderItemId) {
		this.orderItemId = orderItemId;
	}

	public int getOrderId() {
		return orderId;
	}

	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}

	public int getMenuId() {
		return MenuId;
	}

	public void setMenuId(int menuId) {
		MenuId = menuId;
	}

	public int getQuantity() {
		return Quantity;
	}

	public void setQuantity(int quantity) {
		Quantity = quantity;
	}

	public double getItemTotal() {
		return ItemTotal;
	}

	public void setItemTotal(double itemTotal) {
		ItemTotal = itemTotal;
	}

}
