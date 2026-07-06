package com.tap.model;

import com.tap.DAOImpl.MenuDAOImpl;

public class CartItem {

	private int menuId;
	private int restaurantId;
	private String name;
	private double price;
	private int quantity;

	public CartItem(int menuId, int resataurantId, String name, double price, int quantity) {
		super();
		this.menuId = menuId;
		this.restaurantId = resataurantId;
		this.name = name;
		this.price = price;
		this.quantity = quantity;
	}

	public int getMenuId() {
		return menuId;
	}

	public void setMenuId(int menuId) {
		this.menuId = menuId;
	}

	public int getRestaurantId() {
		return restaurantId;
	}

	public void setResataurantId(int resataurantId) {
		this.restaurantId = resataurantId;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public double getTotalPrice() {
		return quantity * price;
	}

	public String getMenuImageUrl() {
		MenuDAOImpl menuDAOImpl = new MenuDAOImpl();

		Menu menu = menuDAOImpl.getMenu(menuId);

		String imageUrl = menu.getMenuImageUrl();

		return imageUrl;
	}

}
