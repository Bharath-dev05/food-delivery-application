package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.MenuDAO;
import com.tap.model.Menu;
import com.tap.utils.DBConnection;

public class MenuDAOImpl implements MenuDAO {

	@Override
	public void addMenu(Menu menu) {
		String Query = "INSERT INTO `menu` (`MenuId`,`RestaurantId`,`ItemName`,`Description`,`Price`,`IsAvailable`,`Category`,`MenuImageUrl`)"
				+ "VALUES(?,?,?,?,?,?,?,?)";

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = con.prepareStatement(Query);
			pstmt.setInt(1, menu.getMenuId());
			pstmt.setInt(2, menu.getRestaurantId());
			pstmt.setString(3, menu.getItemName());
			pstmt.setString(4, menu.getDescription());
			pstmt.setDouble(5, menu.getPrice());
			pstmt.setBoolean(6, menu.isAvailable());
			pstmt.setString(7, menu.getCategory());
			pstmt.setString(8, menu.getMenuImageUrl());

			int res = pstmt.executeUpdate();

			System.out.println(res + " row affected");

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	@Override
	public Menu getMenu(int menuId) {

		String Query = "SELECT * FROM `menu` WHERE MenuId = ? ";

		Menu menu = null;

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = con.prepareStatement(Query);
			pstmt.setInt(1, menuId);

			ResultSet result = pstmt.executeQuery();

			while (result.next()) {
				menu = new Menu(

						result.getInt(1), result.getInt(2), result.getString(3), result.getString(4),
						result.getDouble(5), result.getBoolean(6), result.getString(7), result.getTimestamp(8),
						result.getTimestamp(9), result.getTimestamp(10), result.getString(11)

				);

			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return menu;
	}

	@Override
	public List<Menu> getAllMenus() {
		String Query = "SELECT * FROM `menu`";
		List<Menu> list = new ArrayList<>();

		Connection con = DBConnection.getConnection();

		try {
			Statement stmt = con.createStatement();

			ResultSet result = stmt.executeQuery(Query);

			while (result.next()) {

				Menu menu = new Menu(

						result.getInt(1), result.getInt(2), result.getString(3), result.getString(4),
						result.getDouble(5), result.getBoolean(6), result.getString(7), result.getTimestamp(8),
						result.getTimestamp(9), result.getTimestamp(10), result.getString(11)

				);
				list.add(menu);
			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public void updateMenu(Menu menu) {

		String Query = "UPDATE menu SET RestaurantId=?, ItemName=?, Description=?, Price=?,"
				+ "   IsAvailable=?, Category=?, UpdatedAt=NOW() , MenuImageUrl=?" + "WHERE MenuId=?";

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = con.prepareStatement(Query);
			pstmt.setInt(1, menu.getRestaurantId());
			pstmt.setString(2, menu.getItemName());
			pstmt.setString(3, menu.getDescription());
			pstmt.setDouble(4, menu.getPrice());
			pstmt.setBoolean(5, menu.isAvailable());
			pstmt.setString(6, menu.getCategory());
			pstmt.setString(7, menu.getMenuImageUrl());
			pstmt.setInt(8, menu.getMenuId());

			pstmt.executeUpdate();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	@Override
	public void deleteMenu(int menuId) {

		String Query = "UPDATE `menu`" + "SET `DeletedAt` = NOW(), IsAvailable=?" + "WHERE `MenuId`=?";

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = con.prepareStatement(Query);
			pstmt.setBoolean(1, false);
			pstmt.setInt(2, menuId);

			int res = pstmt.executeUpdate();

			System.out.println(res + " rows affected");

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	public List<Menu> getMenuByRestaurantId(int restaurantId) {

		List<Menu> menuList = new ArrayList<>();

		String query = "SELECT * FROM menu WHERE RestaurantId=?";

		try {

			Connection con = DBConnection.getConnection();

			PreparedStatement pstmt = con.prepareStatement(query);

			pstmt.setInt(1, restaurantId);

			ResultSet rs = pstmt.executeQuery();

			while (rs.next()) {

				Menu menu = new Menu();

				menu.setMenuId(rs.getInt("MenuId"));
				menu.setRestaurantId(rs.getInt("RestaurantId"));
				menu.setItemName(rs.getString("ItemName"));
				menu.setDescription(rs.getString("Description"));
				menu.setPrice(rs.getDouble("Price"));
				menu.setAvailable(rs.getBoolean("IsAvailable"));
				menu.setCategory(rs.getString("Category"));
				menu.setMenuImageUrl(rs.getString("MenuImageUrl"));

				menuList.add(menu);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return menuList;
	}

//	@Override
//	public String getMenuImageUrl(int menuId) {
//
//		String Query = "SELECT `MenuImageUrl` FROM `menu` WHERE MenuId = ? ";
//
//		Menu menu = null;
//
//		Connection con = DBConnection.getConnection();
//
//		try {
//			PreparedStatement pstmt = con.prepareStatement(Query);
//			pstmt.setInt(1, menuId);
//
//			ResultSet result = pstmt.executeQuery();
//
//			while (result.next()) {
//				menu = new Menu(
//
//						result.getInt(1), result.getInt(2), result.getString(3), result.getString(4),
//						result.getDouble(5), result.getBoolean(6), result.getString(7), result.getTimestamp(8),
//						result.getTimestamp(9), result.getTimestamp(10), result.getString(11)
//
//				);
//
//			}
//
//		} catch (SQLException e) {
//			// TODO Auto-generated catch block
//			e.printStackTrace();
//		}
//
//		return menu;
//	}
}
