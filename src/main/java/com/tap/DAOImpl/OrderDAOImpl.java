package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.OrderDAO;
import com.tap.model.Order;
import com.tap.model.OrderStatus;
import com.tap.model.PaymentMethod;
import com.tap.utils.DBConnection;

public class OrderDAOImpl implements OrderDAO {

	@Override
	public int addOrder(Order order) {

		int orderId = 0;

		String query = "INSERT INTO order_table(UserId,RestaurantId,OrderDate,TotalAmount,Status,"
				+ "PaymentMethod,DeliveryAgentId,PaymentId,RazorpayOrderId,PaymentStatus) "
				+ "VALUES(?,?,?,?,?,?,?,?,?,?)";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement pstmt = con.prepareStatement(query, Statement.RETURN_GENERATED_KEYS)) {

			pstmt.setInt(1, order.getUserId());

			pstmt.setInt(2, order.getRestaurantId());

			pstmt.setTimestamp(3, order.getOrderDate());

			pstmt.setDouble(4, order.getTotalAmount());

			pstmt.setString(5, order.getStatus().name());

			pstmt.setString(6, order.getPaymentMethod().name());

			if (order.getDeliveryAgentId() == 0)
				pstmt.setNull(7, java.sql.Types.INTEGER);
			else
				pstmt.setInt(7, order.getDeliveryAgentId());

			pstmt.setString(8, order.getPaymentId());

			pstmt.setString(9, order.getRazorpayOrderId());

			pstmt.setString(10, order.getPaymentStatus());

			pstmt.executeUpdate();

			ResultSet rs = pstmt.getGeneratedKeys();

			if (rs.next()) {
				orderId = rs.getInt(1);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return orderId;
	}

	@Override
	public Order getOrder(int orderId) {

		String Query = "SELECT * FROM `order_table` " + "WHERE `OrderId` = ?";

		ResultSet result = null;

		Order order = null;

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = con.prepareStatement(Query);
			pstmt.setInt(1, orderId);

			result = pstmt.executeQuery();

			if (result.next()) {
				order = new Order(

						result.getInt("OrderId"), result.getInt("UserId"), result.getInt("RestaurantId"),
						result.getTimestamp("OrderDate"), result.getDouble("TotalAmount"),
						OrderStatus.valueOf(result.getString("Status")),
						PaymentMethod.valueOf(result.getString("PaymentMethod")));

			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return order;
	}

	@Override
	public List<Order> getAllOrders() {
		String Query = "SELECT * FROM `order_table`";
		List<Order> list = new ArrayList<>();

		Connection con = DBConnection.getConnection();

		try {
			Statement stmt = con.createStatement();

			ResultSet result = stmt.executeQuery(Query);

			while (result.next()) {

				list.add(new Order(result.getInt("OrderId"), result.getInt("UserId"), result.getInt("RestaurantId"),
						result.getTimestamp("OrderDate"), result.getDouble("TotalAmount"),
						OrderStatus.valueOf(result.getString("Status")),
						PaymentMethod.valueOf(result.getString("PaymentMethod"))));
			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public void updateOrder(Order order) {
		String Query = "UPDATE `order_table` SET `UserId`=? , `RestaurantId`=? , `OrderDate`=? , `TotalAmount`=?, `Status`=? , `PaymentMethod`=?"
				+ "WHERE `OrderId`=?";

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = con.prepareStatement(Query);
			pstmt.setInt(1, order.getUserId());
			pstmt.setInt(2, order.getRestaurantId());
			pstmt.setTimestamp(3, order.getOrderDate());
			pstmt.setDouble(4, order.getTotalAmount());
			pstmt.setString(5, order.getStatus().name());
			pstmt.setString(6, order.getPaymentMethod().name());
			pstmt.setInt(7, order.getOrderId());

			pstmt.executeUpdate();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	@Override
	public void deleteOrder(int orderId) {
		String Query = "DELETE FROM `order_table` WHERE `OrderId` =?";

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = con.prepareStatement(Query);
			pstmt.setInt(1, orderId);

			int res = pstmt.executeUpdate();

			System.out.println(res + " row affected");

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	public List<Order> getOrdersByUserId(int UserId) {

		String Query = "SELECT * FROM order_table WHERE UserId = ?";
		List<Order> orderList = new ArrayList<>();

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = con.prepareStatement(Query);
			pstmt.setInt(1, UserId);
			ResultSet result = pstmt.executeQuery();

			while (result.next()) {
				Order order = new Order();

				order.setOrderId(result.getInt("UserId"));
				order.setRestaurantId(result.getInt("RestaurantId"));
				order.setOrderDate(result.getTimestamp("OrderDate"));
				order.setTotalAmount(result.getDouble("TotalAmount"));
				order.setStatus(OrderStatus.valueOf(result.getString("Status")));
				order.setPaymentMethod(PaymentMethod.valueOf(result.getString("PaymentMethod")));

				orderList.add(order);
			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return orderList;

	}

	@Override
	public int getOrderCount() {

		String query = "SELECT COUNT(*) FROM order_table";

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
	public double getTotalRevenue() {

		String query = "SELECT SUM(TotalAmount) FROM order_table";

		double revenue = 0;

		try (Connection con = DBConnection.getConnection();
				PreparedStatement pstmt = con.prepareStatement(query);
				ResultSet rs = pstmt.executeQuery()) {

			if (rs.next()) {
				revenue = rs.getDouble(1);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return revenue;
	}

	@Override
	public void assignDeliveryAgent(int orderId, int deliveryAgentId) {

		String query = "UPDATE order_table " + "SET DeliveryAgentId=?, Status=? " + "WHERE OrderId=?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement pstmt = con.prepareStatement(query)) {

			pstmt.setInt(1, deliveryAgentId);

			pstmt.setString(2, OrderStatus.assigned.name());

			pstmt.setInt(3, orderId);

			pstmt.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public List<Order> getOrdersByDeliveryAgent(int deliveryAgentId) {

		List<Order> orders = new ArrayList<>();

		String query = "SELECT * FROM order_table WHERE DeliveryAgentId=? ORDER BY OrderDate DESC";

		try (Connection con = DBConnection.getConnection(); PreparedStatement pstmt = con.prepareStatement(query)) {

			pstmt.setInt(1, deliveryAgentId);

			ResultSet rs = pstmt.executeQuery();

			while (rs.next()) {

				Order order = new Order();

				order.setOrderId(rs.getInt("OrderId"));
				order.setUserId(rs.getInt("UserId"));
				order.setRestaurantId(rs.getInt("RestaurantId"));
				order.setDeliveryAgentId(rs.getInt("DeliveryAgentId"));
				order.setOrderDate(rs.getTimestamp("OrderDate"));
				order.setPaymentMethod(PaymentMethod.valueOf(rs.getString("PaymentMethod")));
				order.setStatus(OrderStatus.valueOf(rs.getString("Status")));
				order.setTotalAmount(rs.getDouble("TotalAmount"));

				orders.add(order);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return orders;
	}

	@Override
	public void updateOrderStatus(int orderId, OrderStatus status) {

		String query = "UPDATE order_table SET Status=? WHERE OrderId=?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement pstmt = con.prepareStatement(query)) {

			pstmt.setString(1, status.name());

			pstmt.setInt(2, orderId);

			pstmt.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}

	}

}
