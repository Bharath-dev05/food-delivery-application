package com.tap.DAO;

import java.util.List;

import com.tap.model.User;

public interface UserDAO {

	public List<User> getAllUsers();

	public void addUser(User user);

	public void DeleteUser(int userId);

	public User getUseById(int userId);

	public boolean updateUser(User user);

	int getUserCount();

	List<User> getDeliveryAgents();

	void assignDeliveryAgent(int orderId, int deliveryAgentId);

}
