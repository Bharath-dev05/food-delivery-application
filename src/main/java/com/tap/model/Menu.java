package com.tap.model;

import java.sql.Timestamp;

public class Menu {

	int menuId;
	int restaurantId;
	String itemName;
	String description;
	double price;
	boolean isAvailable;
	String category;
	Timestamp createdAt;
	Timestamp updatedAt;
	Timestamp deletedAt;
	String MenuImageUrl;

	@Override
	public String toString() {
		return "Menu [menuId=" + menuId + ", RestaurantId=" + restaurantId + ", itemName=" + itemName + ", description="
				+ description + ", price=" + price + ", isAvailable=" + isAvailable + ", category=" + category
				+ ", createdAt=" + createdAt + ", updatedAt=" + updatedAt + ", deletedAt=" + deletedAt + "]";
	}

	public Menu() {
	};

	public Menu(int menuId, int restaurantId, String itemName, String description, double price, boolean isAvailable,
			String category, Timestamp updatedAt, Timestamp deletedAt, String MenuImageUrl) {
		super();
		this.menuId = menuId;
		this.restaurantId = restaurantId;
		this.itemName = itemName;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		this.category = category;
		this.updatedAt = updatedAt;
		this.deletedAt = deletedAt;
		this.MenuImageUrl = MenuImageUrl;
	}

	public Menu(int menuId, int restaurantId, String itemName, String description, double price, boolean isAvailable,
			String category) {
		super();
		this.menuId = menuId;
		this.restaurantId = restaurantId;
		this.itemName = itemName;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		this.category = category;

	}

	// update
	public Menu(int menuId, int restaurantId, String itemName, String description, double price, boolean isAvailable,
			String category, Timestamp updatedAt, String MenuImageUrl) {
		super();
		this.menuId = menuId;
		this.restaurantId = restaurantId;
		this.itemName = itemName;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		this.category = category;
		this.updatedAt = updatedAt;
		this.MenuImageUrl = MenuImageUrl;
	}

	public Menu(int menuId, int restaurantId, String itemName, String description, double price, boolean isAvailable,
			String category, String menuImageUrl) {
		super();
		this.menuId = menuId;
		this.restaurantId = restaurantId;
		this.itemName = itemName;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		this.category = category;
		MenuImageUrl = menuImageUrl;
	}

	public Menu(int menuId, int restaurantId, String itemName, String description, double price, boolean isAvailable,
			String category, Timestamp createdAt, Timestamp updatedAt, Timestamp deletedAt, String MenuImageUrl) {
		super();
		this.menuId = menuId;
		this.restaurantId = restaurantId;
		this.itemName = itemName;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		this.category = category;
		this.createdAt = createdAt;
		this.updatedAt = updatedAt;
		this.deletedAt = deletedAt;
		this.MenuImageUrl = MenuImageUrl;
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

	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}

	public String getItemName() {
		return itemName;
	}

	public void setItemName(String itemName) {
		this.itemName = itemName;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public boolean isAvailable() {
		return isAvailable;
	}

	public void setAvailable(boolean isAvailable) {
		this.isAvailable = isAvailable;
	}

	public String getCategory() {
		return category;
	}

	public void setCategory(String category) {
		this.category = category;
	}

	public Timestamp getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(Timestamp createdAt) {
		this.createdAt = createdAt;
	}

	public Timestamp getUpdatedAt() {
		return updatedAt;
	}

	public void setUpdatedAt(Timestamp updatedAt) {
		this.updatedAt = updatedAt;
	}

	public Timestamp getdeletedAt() {
		return deletedAt;
	}

	public void setdeletedAt(Timestamp deletedAt) {
		this.deletedAt = deletedAt;
	}

	public String getMenuImageUrl() {
		return MenuImageUrl;
	}

	public void setMenuImageUrl(String menuImageUrl) {
		MenuImageUrl = menuImageUrl;
	}

}
