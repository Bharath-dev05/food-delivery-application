package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.UserDAO;
import com.tap.model.OrderStatus;
import com.tap.model.User;
import com.tap.utils.DBConnection;

public class UserDAOImpl implements UserDAO {

	@Override
	public List<User> getAllUsers() {
		// TODO Auto-generated method stub
		String Query = "SELECT * FROM user";
		List<User> list = new ArrayList<>();

		Connection con = DBConnection.getConnection();

		try {
			Statement stmt = con.createStatement();

			ResultSet result = stmt.executeQuery(Query);

			while (result.next()) {

				User user = new User(result.getInt("UserId"), result.getString("UserName"),
						result.getString("Password"), result.getString("Email"), result.getInt("PhoneNumber"),
						result.getString("Address"), result.getString("role"), result.getTimestamp("CreatedDate"),
						result.getTimestamp("LastLoginDate")

				);
				list.add(user);
			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public void addUser(User user) {
		String Query = "INSERT INTO `user` (`UserName`,`Email`,`Password`,`PhoneNumber`,`Address`,`Role`,`LastLoginDate`)"
				+ "VALUES(?,?,?,?,?,?,?)";

		Connection con = DBConnection.getConnection();

		if (con == null) {
			throw new RuntimeException("Database connection is null");
		}

		try {
			PreparedStatement pstmt = con.prepareStatement(Query);
			pstmt.setString(1, user.getUserName());
			pstmt.setString(2, user.getEmail());
			pstmt.setString(3, user.getPassword());
			pstmt.setInt(4, user.getPhoneNumber());
			pstmt.setString(5, user.getAddress());
			pstmt.setString(6, user.getRole());
			pstmt.setTimestamp(7, new Timestamp(System.currentTimeMillis()));

			int res = pstmt.executeUpdate();
			System.out.println(res + " row affected");

		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	@Override
	public void DeleteUser(int userId) {
		String Query = "DELETE from user WHERE `UserId` =?";

		try {
			Connection con = DBConnection.getConnection();

			PreparedStatement pstmt = con.prepareStatement(Query);

			pstmt.setInt(1, userId);
			pstmt.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public User getUseById(int userId) {

		String Query = "SELECT * FROM `user` WHERE `UserId` = ?";

		User user = null;

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = con.prepareStatement(Query);
			pstmt.setInt(1, userId);

			ResultSet result = pstmt.executeQuery();

			if (result.next()) {
				user = new User(result.getInt(1), result.getString(2), result.getString(3), result.getString(4),
						result.getInt(5), result.getString(6), result.getString(7), result.getTimestamp(8),
						result.getTimestamp(9));
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return user;
	}

	@Override
	public boolean updateUser(User user) {
		String Query = "UPDATE user SET UserName = ?, Password=? , Email=?,PhoneNumber=?, Address=?, Role=? ,LastLoginDate=?"
				+ "WHERE UserId = ?";

		try {
			Connection con = DBConnection.getConnection();

			PreparedStatement pstmt = con.prepareStatement(Query);
			pstmt.setString(1, user.getUserName());
			pstmt.setString(2, user.getPassword());
			pstmt.setString(3, user.getEmail());
			pstmt.setInt(4, user.getPhoneNumber());

			pstmt.setString(5, user.getAddress());
			pstmt.setString(6, user.getRole());
			pstmt.setTimestamp(7, new Timestamp(System.currentTimeMillis()));
			pstmt.setInt(8, user.getUserId());

			return pstmt.executeUpdate() > 0;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return false;
	}

	public User validateUser(String email, String password) {

		User user = null;

		String query = "SELECT * FROM user WHERE email=? AND password=?";

		Connection con = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = con.prepareStatement(query);

			pstmt.setString(1, email);
			pstmt.setString(2, password);

			ResultSet res = pstmt.executeQuery();

			if (res.next()) {

				user = new User();

				user.setUserId(res.getInt("UserId"));
				user.setUserName(res.getString("UserName"));
				user.setEmail(res.getString("Email"));
				user.setPassword(res.getString("Password"));
				user.setAddress(res.getString("Address"));
				user.setRole(res.getString("Role"));
				user.setCreatedDate(res.getTimestamp("CreatedDate"));
				user.setLastLoginDate(res.getTimestamp("LastLoginDate"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return user;
	}

	@Override
	public int getUserCount() {

		String query = "SELECT COUNT(*) FROM user WHERE Role='customer'";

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

	@Override
	public List<User> getDeliveryAgents() {

		List<User> agents = new ArrayList<>();

		String query = "SELECT * FROM user WHERE Role='deliveryAgent'";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement pstmt = con.prepareStatement(query);
				ResultSet rs = pstmt.executeQuery()) {

			while (rs.next()) {

				User user = new User();

				user.setUserId(rs.getInt("UserId"));
				user.setUserName(rs.getString("UserName"));
				user.setEmail(rs.getString("Email"));
				user.setRole(rs.getString("Role"));

				agents.add(user);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return agents;
	}

	@Override
	public void assignDeliveryAgent(int orderId, int deliveryAgentId) {

		String query = "UPDATE orders " + "SET DeliveryAgentId=?, Status=? " + "WHERE OrderId=?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement pstmt = con.prepareStatement(query)) {

			pstmt.setInt(1, deliveryAgentId);

			pstmt.setString(2, OrderStatus.assigned.name());

			pstmt.setInt(3, orderId);

			pstmt.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

}
