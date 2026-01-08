package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import org.apache.catalina.User;
import com.entity.*;
public class UserDao {
	private Connection conn;

	public Connection getConn() {
		return conn;
	}

	public void setConn(Connection conn) {
		this.conn = conn;
	}

	public UserDao(Connection conn) {
		super();
		this.conn = conn;
	}

	public int register(com.entity.User u) {
		int i = 0;

		try {
			String sql = ("insert into user_details(full_name,email,password) values(?,?,?)");
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, u.getFullname());
			ps.setString(2, u.getEmail());
			ps.setString(3, u.getPassword());

			i = ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return i;
	}

	public int loginUser(String email, String password) {
		int i = 0;
		Connection conn = null;
		try {
			conn = getConn();
			PreparedStatement pst = conn.prepareStatement("select * from User_details where email=? and password=?");
			
			pst.setString(1, email);
			pst.setString(2, password);
               			
			
			ResultSet rs = pst.executeQuery();
			if (rs.next()) {
				i = 1;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return i;
	}
}
