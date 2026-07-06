package com.tap.testing;

import java.util.List;

import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.User;

public class UserTesting {

	public static void main(String[] args) {
//		UserDAOImpl udoi = new UserDAOImpl();
//
//		List<User> allUsers = udoi.getAllUsers();
//
//		for (User user : allUsers) {
//			System.out.println(user);
//		}

//		udoi.DeleteUser(2);
//		System.out.println(udoi.getUseById(2));

//		User usr = udoi.getUseById(3);
//		usr.setUserName("JOHN");
//
//		udoi.updateUser(usr);
//
//		System.out.println(udoi.getUseById(3));

//		User user = new User("Sam", "sam@gmail.com", "sam@123", "kolar", "customer");
//
//		udoi.addUser(user);

		UserDAOImpl dao = new UserDAOImpl();

		List<User> agents = dao.getDeliveryAgents();

		for (User u : agents) {

			System.out.println(u.getUserName());
		}

	}

}
