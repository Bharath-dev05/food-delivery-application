package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.RestaurantDAO;
import com.tap.model.Restaurant;
import com.tap.utils.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO {

	@Override
	public void addRestaurant(Restaurant restaurant) {

		String Query = "INSERT INTO `restaurant` (`Name`,`CuisineType`,`DeliveryTime`,`Address`,`Rating`,`IsActive`,`restaurantImageURL`) "
				+ "VALUES (?,?,?,?,?,?,?)";

		try {
			Connection con = DBConnection.getConnection();

			PreparedStatement pstmt = con.prepareStatement(Query);
			pstmt.setString(1, restaurant.getName());
			pstmt.setString(2, restaurant.getCuisineType());
			pstmt.setInt(3, restaurant.getDeliveryTime());
			pstmt.setString(4, restaurant.getAddress());
			pstmt.setDouble(5, restaurant.getRating());
			pstmt.setBoolean(6, restaurant.isActive());
			pstmt.setString(7, restaurant.getRestaurantImageURL());

			int res = pstmt.executeUpdate();
			System.out.println(res + " row affected");

		} catch (SQLException e) {
		}

	}

	@Override
	public Restaurant getRestaurant(int restaurantId) {
		String Query = "SELECT * FROM restaurant WHERE restaurantId = ?";

		Restaurant restaurant = null;

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = con.prepareStatement(Query);
			pstmt.setInt(1, restaurantId);

			ResultSet result = pstmt.executeQuery();

			if (result.next()) {
				restaurant = new Restaurant(result.getInt("RestaurantId"), result.getString("Name"),
						result.getString("CuisineType"), result.getInt("DeliveryTime"), result.getString("Address"),
						result.getDouble("Rating"), result.getBoolean("IsActive"),
						result.getString("RestaurantImageURL")

				);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return restaurant;
	}

	@Override
	public List<Restaurant> getAllRestaurants() {
		List<Restaurant> list = new ArrayList<Restaurant>();

		String Query = "SELECT * FROM `restaurant`";

		try {
			Connection con = DBConnection.getConnection();

			Statement stmt = con.createStatement();

			ResultSet result = stmt.executeQuery(Query);

			while (result.next()) {

				Restaurant restaurant = new Restaurant(result.getInt("RestaurantId"), result.getString("Name"),
						result.getString("CuisineType"), result.getInt("DeliveryTime"), result.getString("Address"),
						result.getDouble("Rating"), result.getBoolean("IsActive"),
						result.getString("RestaurantImageURL"));

				list.add(restaurant);

			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public void updateRestaurant(Restaurant restaurant) {

		String query = "UPDATE restaurant SET " + "Name=?, " + "CuisineType=?, " + "DeliveryTime=?, " + "Address=?, "
				+ "Rating=?, " + "RestaurantImageURL=? " + "WHERE RestaurantId=?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement pstmt = con.prepareStatement(query)) {

			pstmt.setString(1, restaurant.getName());

			pstmt.setString(2, restaurant.getCuisineType());

			pstmt.setInt(3, restaurant.getDeliveryTime());

			pstmt.setString(4, restaurant.getAddress());

			pstmt.setDouble(5, restaurant.getRating());

			pstmt.setString(6, restaurant.getRestaurantImageURL());

			pstmt.setInt(7, restaurant.getRestaurantId());

			pstmt.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	public void deleteRestaurant(int restaurantId) {

		Connection con = null;

		try {

			con = DBConnection.getConnection();

			con.setAutoCommit(false);

			String deleteMenu = "DELETE FROM menu WHERE RestaurantId=?";

			PreparedStatement menuStmt = con.prepareStatement(deleteMenu);

			menuStmt.setInt(1, restaurantId);

			menuStmt.executeUpdate();

			String deleteRestaurant = "DELETE FROM restaurant " + "WHERE RestaurantId=?";

			PreparedStatement restaurantStmt = con.prepareStatement(deleteRestaurant);

			restaurantStmt.setInt(1, restaurantId);

			restaurantStmt.executeUpdate();

			con.commit();

		} catch (Exception e) {

			try {
				if (con != null)
					con.rollback();
			} catch (Exception ex) {
				ex.printStackTrace();
			}

			e.printStackTrace();
		}
	}

	@Override
	public void updateStatus(int restaurantId, boolean status) {

		String query = "UPDATE restaurant " + "SET IsActive = ? " + "WHERE RestaurantId = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement pstmt = con.prepareStatement(query)) {

			pstmt.setBoolean(1, status);
			pstmt.setInt(2, restaurantId);

			pstmt.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	@Override
	public int getRestaurantCount() {

		String query = "SELECT COUNT(*) FROM restaurant";

		int count = 0;

		try (Connection con = DBConnection.getConnection();
				PreparedStatement pstmt = con.prepareStatement(query);
				ResultSet rs = pstmt.executeQuery()) {

			if (rs.next()) {
				count = rs.getInt(1);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return count;
	}
}
