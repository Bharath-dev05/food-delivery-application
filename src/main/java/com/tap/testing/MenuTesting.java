package com.tap.testing;

import com.tap.DAOImpl.MenuDAOImpl;

public class MenuTesting {

	public static void main(String[] args) {

		MenuDAOImpl mdaoi = new MenuDAOImpl();

//		Menu u = new Menu(8, 2, "Idli Sambar", "Deep fried french fries", 99.00, true, "veg",
//				new Timestamp(System.currentTimeMillis()),
//				"https://shwetainthekitchen.com/idli-sambar-recipe-tiffin-sambar/");
//
//		mdaoi.addMenu(u);
		// System.out.println(mdaoi.getMenu(6));

		// all Menu

//		List<Menu> allMenus = mdaoi.getAllMenus();
//
//		for (Menu menu : allMenus) {
//			System.out.println(menu);
//		}

		// delete
//		System.out.println(mdaoi.getMenu(6));
//		mdaoi.deleteMenu(6);
//		System.out.println(mdaoi.getMenu(6));

		// update
//		System.out.println(mdaoi.getMenu(2));

		// Menu u = new Menu(2, 2, "Chicken Biriyani", "Hot and Spicy ", 199.00, true,
		// "Non veg");

//		mdaoi.updateMenu(u);
//		mdaoi.deleteMenu(2);
		System.out.println(mdaoi.getMenu(8));

	}

}
