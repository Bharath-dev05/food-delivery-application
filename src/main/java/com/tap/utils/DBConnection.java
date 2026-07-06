package com.tap.utils;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

	static final String URL = "jdbc:mysql://localhost:3306/food_application";
	static final String USER_NAME = "root";
	static final String PASSWORD = "root12345";
	static Connection con = null;

	public static Connection getConnection() {

		try {

			Class.forName("com.mysql.cj.jdbc.Driver");

			con = DriverManager.getConnection(URL, USER_NAME, PASSWORD);

		} catch (Exception e) {
			System.out.println("Connection Failed");
			e.printStackTrace();
		}
		return con;

	}
}
