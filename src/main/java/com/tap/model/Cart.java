package com.tap.model;

import java.util.HashMap;
import java.util.Map;

public class Cart {

	static Map<Integer, CartItem> items;

	public Cart() {
		items = new HashMap<>();
	}

	static public Map<Integer, CartItem> getItems() {
		return items;
	}

	public static void addItem(CartItem cartItem) {

		int menuId = cartItem.getMenuId();

		if (items.containsKey(menuId)) {
			CartItem existingItem = items.get(menuId);
			existingItem.setQuantity(existingItem.getQuantity() + 1);
		} else {
			items.put(menuId, cartItem);
		}
	}

	public void updateItem(int menuId, int quantity) {

		if (items.containsKey(menuId)) {
			CartItem cartItem = items.get(menuId);
			cartItem.setQuantity(quantity);

		}

	}

	public void deleteItem(int menuId) {
		items.remove(menuId);

	}

}
