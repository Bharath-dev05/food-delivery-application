package com.tap.testing;

import java.sql.Connection;

import com.tap.utils.DBConnection;

public class DBTest {

	public static void main(String[] args) {

		Connection con = DBConnection.getConnection();

		if (con == null) {
			System.out.println("DB Conection UnSuccessfull");
		} else {
			System.out.println("DB Conection Successfull");

		}

	}

}
