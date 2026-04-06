package com.shashi.service;

import com.shashi.beans.UserBean;

public interface UserService {

	/*
	 * private String userName; private Long mobileNo; private String emailId;
	 * private String address; private int pinCode; private String password;
	 */

	public String registerUser(String userName, Long mobileNo, String emailId, String address, int pinCode,
			String password);

	public String registerUser(UserBean user);

	public boolean isRegistered(String emailId);

	public String isValidCredential(String emailId, String password);

	public UserBean getUserDetails(String emailId, String password);
	
	/**
	 * Gets user details by email without requiring password
	 * @param emailId Email ID of the user
	 * @return UserBean with user details or null if not found
	 */
	public UserBean getUserDetailsByEmail(String emailId);

	public String getFName(String emailId);

	public String getUserAddr(String userId);
	
	/**
	 * Gets the user type for the given email
	 * @param email User's email
	 * @return User type (admin/user) or empty string if not found
	 */
	public String getUserType(String email);
}
