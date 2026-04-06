package com.shashi.service.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.shashi.beans.UserBean;
import com.shashi.service.UserService;
import com.shashi.utility.DBUtil;
import org.mindrot.jbcrypt.BCrypt;

public class UserServiceImpl implements UserService {

	private static final Logger LOGGER = Logger.getLogger(UserServiceImpl.class.getName());

	@Override
	public String getUserType(String email) {
		String userType = "";
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		try {
			conn = DBUtil.provideConnection();
			ps = conn.prepareStatement("SELECT usertype FROM user WHERE email = ?");
			ps.setString(1, email);
			rs = ps.executeQuery();
			
			if (rs.next()) {
				userType = rs.getString("usertype");
			}
			
		} catch (SQLException e) {
			LOGGER.log(Level.SEVERE, "Error getting user type for: " + email, e);
		} finally {
			DBUtil.closeConnection(rs);
			DBUtil.closeConnection(ps);
			DBUtil.closeConnection(conn);
		}
		
		return userType != null ? userType : "";
	}

	@Override
	public String registerUser(String userName, Long mobileNo, String emailId, String address, int pinCode,
			String password) {

		UserBean user = new UserBean(userName, mobileNo, emailId, address, pinCode, password);

		String status = registerUser(user);

		return status;
	}

	/**
	 * Registers a new user with secure password hashing
	 */
	@Override
	public String registerUser(UserBean user) {
		String status = "User Registration Failed!";
		Connection conn = null;
		PreparedStatement ps = null;
		
		try {
			// Check if user already exists
			boolean isRegtd = isRegistered(user.getEmail());
			if (isRegtd) {
				return "Email Id Already Registered!";
			}
			
			// Generate a secure BCrypt hash with 10 rounds (default)
			String hashedPassword = BCrypt.hashpw(user.getPassword(), BCrypt.gensalt());
			
			// Set the hashed password back to user object
			user.setPassword(hashedPassword);
			
			conn = DBUtil.provideConnection();
			
			if (conn != null) {
				ps = conn.prepareStatement("INSERT INTO user (name, mobile, email, address, pincode, password, usertype) VALUES (?,?,?,?,?,?,'user')");
				ps.setString(1, user.getName());
				ps.setLong(2, user.getMobile());
				ps.setString(3, user.getEmail());
				ps.setString(4, user.getAddress());
				ps.setInt(5, user.getPinCode());
				ps.setString(6, user.getPassword());
				
				int rowsAffected = ps.executeUpdate();
				if (rowsAffected > 0) {
					status = "User Registered Successfully!";
					LOGGER.info("New user registered: " + user.getEmail());
				}
			}
		} catch (SQLException e) {
			LOGGER.log(Level.SEVERE, "Error during user registration for: " + user.getEmail(), e);
		} catch (Exception e) {
			status = "Error: " + e.getMessage();
			LOGGER.log(Level.SEVERE, "Unexpected error registering user", e);
		} finally {
			DBUtil.closeConnection(ps);
			DBUtil.closeConnection(conn);
		}
		
		return status;
	}

	/**
	 * Checks if a user with the given email is already registered
	 */
	@Override
	public boolean isRegistered(String emailId) {
		boolean flag = false;
		Connection con = null;
		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			con = DBUtil.provideConnection();
			if (con == null) {
				return false; // Assume not registered if can't connect
			}
			
			ps = con.prepareStatement("SELECT 1 FROM user WHERE email=? LIMIT 1");
			ps.setString(1, emailId);
			rs = ps.executeQuery();
			
			if (rs.next()) {
				flag = true;
			}
		} catch (SQLException e) {
			LOGGER.log(Level.SEVERE, "Error checking if user is registered", e);
		} finally {
			DBUtil.closeAll(rs, ps, con);
		}

		return flag;
	}

	/**
	 * Validates user credentials with secure password verification using BCrypt
	 */
	@Override
	public String isValidCredential(String emailId, String password) {
		String status = "Login Denied! Incorrect Username or Password";
		Connection con = null;
		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			con = DBUtil.provideConnection();
			if (con == null) {
				return "Database connection failed";
			}
			
			// Get the stored password hash and user type
			ps = con.prepareStatement("SELECT password, usertype FROM user WHERE email=?");
			ps.setString(1, emailId);
			rs = ps.executeQuery();

			if (rs.next()) {
				String storedPasswordHash = rs.getString("password");
				try {
					// Verify password using BCrypt
					if (BCrypt.checkpw(password, storedPasswordHash)) {
						status = "valid";
					}
				} catch (IllegalArgumentException e) {
					// Handle invalid hash format (for backward compatibility)
					if (password.equals(storedPasswordHash)) {
						status = "valid";
						// Upgrade the password to hashed version
						upgradePassword(emailId, password);
					}
				}
			}
		} catch (SQLException e) {
			status = "Database Error: " + e.getMessage();
			LOGGER.log(Level.SEVERE, "Error validating credentials", e);
		} finally {
			DBUtil.closeAll(rs, ps, con);
		}
		return status;
	}

	/**
	 * Gets user details after validating credentials
	 */
	@Override
	public UserBean getUserDetails(String emailId, String password) {
		UserBean user = null;
		Connection con = null;
		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			// First validate credentials
			String validationStatus = isValidCredential(emailId, password);
			if (!"valid".equals(validationStatus)) {
				return null; // Invalid credentials
			}
			
			// Get user details if credentials are valid
			con = DBUtil.provideConnection();
			ps = con.prepareStatement("SELECT * FROM user WHERE email=?");
			ps.setString(1, emailId);
			rs = ps.executeQuery();

			if (rs.next()) {
				user = new UserBean();
				user.setName(rs.getString("name"));
				user.setMobile(rs.getLong("mobile"));
				user.setEmail(rs.getString("email"));
				user.setAddress(rs.getString("address"));
				user.setPinCode(rs.getInt("pincode"));
				// Don't expose password hash to the client
				user.setPassword("*****");
			}
		} catch (SQLException e) {
			LOGGER.log(Level.SEVERE, "Error getting user details", e);
		} finally {
			DBUtil.closeAll(rs, ps, con);
		}

		return user;
	}

	@Override
	public String getFName(String emailId) {
		String fname = "";
		Connection con = null;
		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			con = DBUtil.provideConnection();
			ps = con.prepareStatement("SELECT name FROM user WHERE email=?");
			ps.setString(1, emailId);
			rs = ps.executeQuery();

			if (rs.next()) {
				fname = rs.getString(1);
				// Get first name only
				String[] nameParts = fname.split(" ");
				if (nameParts.length > 0) {
					fname = nameParts[0];
				}
			}
		} catch (SQLException e) {
			LOGGER.log(Level.SEVERE, "Error getting first name", e);
		} finally {
			DBUtil.closeAll(rs, ps, con);
		}

		return fname;
	}

	@Override
	public UserBean getUserDetailsByEmail(String emailId) {
		UserBean user = null;
		Connection con = null;
		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			con = DBUtil.provideConnection();
			ps = con.prepareStatement("SELECT * FROM user WHERE email=?");
			ps.setString(1, emailId);
			rs = ps.executeQuery();

			if (rs.next()) {
				user = new UserBean();
				user.setName(rs.getString("name"));
				user.setMobile(rs.getLong("mobile"));
				user.setEmail(rs.getString("email"));
				user.setAddress(rs.getString("address"));
				user.setPinCode(rs.getInt("pincode"));
				// Don't expose password hash to the client
				user.setPassword("*****");
			}
		} catch (SQLException e) {
			LOGGER.log(Level.SEVERE, "Error getting user details by email", e);
		} finally {
			DBUtil.closeAll(rs, ps, con);
		}

		return user;
	}

	@Override
	public String getUserAddr(String userId) {
		String userAddr = "";
		Connection con = null;
		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			con = DBUtil.provideConnection();
			ps = con.prepareStatement("SELECT address FROM user WHERE email=?");
			ps.setString(1, userId);
			rs = ps.executeQuery();

			if (rs.next()) {
				userAddr = rs.getString(1);
			}
		} catch (SQLException e) {
			LOGGER.log(Level.SEVERE, "Error getting user address", e);
		} finally {
			DBUtil.closeAll(rs, ps, con);
		}

		return userAddr;
	}
	

	
	/**
	 * Upgrade a user's password from plain text to BCrypt hashed
	 */
	private void upgradePassword(String email, String plainPassword) {
		// Generate a secure BCrypt hash with 10 rounds (default)
		String hashedPassword = BCrypt.hashpw(plainPassword, BCrypt.gensalt());
		Connection con = null;
		PreparedStatement ps = null;
		
		try {
			con = DBUtil.provideConnection();
			ps = con.prepareStatement("UPDATE user SET password = ? WHERE email = ?");
			ps.setString(1, hashedPassword);
			ps.setString(2, email);
			int updated = ps.executeUpdate();
			
			if (updated > 0) {
				LOGGER.info("Successfully upgraded password for user: " + email);
			} else {
				LOGGER.warning("No user found with email: " + email);
			}
		} catch (SQLException e) {
			LOGGER.log(Level.SEVERE, "Error upgrading password for user: " + email, e);
		} finally {
			DBUtil.closeConnection(ps);
			DBUtil.closeConnection(con);
		}
	}
	
}
