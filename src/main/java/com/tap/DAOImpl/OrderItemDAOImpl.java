package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.OrderItemDAO;
import com.tap.model.OrderItem;
import com.tap.utils.DBConnection;

public class OrderItemDAOImpl implements OrderItemDAO {

	private static final String INSERT = "INSERT INTO order_item(OrderId, MenuId, Quantity, ItemTotal) VALUES(?,?,?,?)";

	private static final String GET_BY_ID = "SELECT * FROM order_item WHERE OrderItemId=?";

	private static final String GET_ALL = "SELECT * FROM order_item";

	private static final String UPDATE = "UPDATE order_item SET OrderId=?, MenuId=?, Quantity=?, ItemTotal=? WHERE OrderItemId=?";

	private static final String DELETE = "DELETE FROM order_item WHERE OrderItemId=?";

	@Override
	public void addOrderItem(OrderItem orderItem) {

		try (Connection con = DBConnection.getConnection(); PreparedStatement pstmt = con.prepareStatement(INSERT)) {

			pstmt.setInt(1, orderItem.getOrderId());
			pstmt.setInt(2, orderItem.getMenuId());
			pstmt.setInt(3, orderItem.getQuantity());
			pstmt.setDouble(4, orderItem.getItemTotal());

			pstmt.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public OrderItem getOrderItem(int orderItemId) {

		OrderItem orderItem = null;

		try (Connection con = DBConnection.getConnection(); PreparedStatement pstmt = con.prepareStatement(GET_BY_ID)) {

			pstmt.setInt(1, orderItemId);

			ResultSet rs = pstmt.executeQuery();

			if (rs.next()) {

				orderItem = new OrderItem(rs.getInt("OrderItemId"), rs.getInt("OrderId"), rs.getInt("MenuId"),
						rs.getInt("Quantity"), rs.getDouble("ItemTotal"));
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return orderItem;
	}

	@Override
	public List<OrderItem> getAllOrderItems() {

		List<OrderItem> orderItems = new ArrayList<>();

		try (Connection con = DBConnection.getConnection();
				PreparedStatement pstmt = con.prepareStatement(GET_ALL);
				ResultSet rs = pstmt.executeQuery()) {

			while (rs.next()) {

				OrderItem orderItem = new OrderItem(rs.getInt("OrderItemId"), rs.getInt("OrderId"), rs.getInt("MenuId"),
						rs.getInt("Quantity"), rs.getDouble("ItemTotal"));

				orderItems.add(orderItem);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return orderItems;
	}

	@Override
	public void updateOrderItem(OrderItem orderItem) {

		try (Connection con = DBConnection.getConnection(); PreparedStatement pstmt = con.prepareStatement(UPDATE)) {

			pstmt.setInt(1, orderItem.getOrderId());
			pstmt.setInt(2, orderItem.getMenuId());
			pstmt.setInt(3, orderItem.getQuantity());
			pstmt.setDouble(4, orderItem.getItemTotal());
			pstmt.setInt(5, orderItem.getOrderItemId());

			pstmt.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public void deleteOrderItem(int orderItemId) {

		try (Connection con = DBConnection.getConnection(); PreparedStatement pstmt = con.prepareStatement(DELETE)) {

			pstmt.setInt(1, orderItemId);

			pstmt.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public List<OrderItem> getOrderItems(int orderId) {

		List<OrderItem> orderItems = new ArrayList<>();

		String query = "SELECT * FROM order_item WHERE OrderId=?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement pstmt = con.prepareStatement(query)) {

			pstmt.setInt(1, orderId);

			ResultSet rs = pstmt.executeQuery();

			while (rs.next()) {

				OrderItem item = new OrderItem();

				item.setOrderItemId(rs.getInt("OrderItemId"));
				item.setOrderId(rs.getInt("OrderId"));
				item.setMenuId(rs.getInt("MenuId"));
				item.setQuantity(rs.getInt("Quantity"));
				item.setItemTotal(rs.getDouble("ItemTotal"));

				orderItems.add(item);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return orderItems;
	}
}