package com.shashi.test;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class TestDBConnection {
    public static void main(String[] args) {
        String url = "jdbc:mysql://localhost:3306/`shopping-cart`?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
        String user = "root";
        String password = "root";
        
        System.out.println("Attempting to connect to the database...");
        System.out.println("URL: " + url);
        System.out.println("User: " + user);
        
        try {
            // Load the MySQL JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("MySQL JDBC Driver loaded successfully.");
            
            // Try to establish a connection
            try (Connection conn = DriverManager.getConnection(url, user, password)) {
                System.out.println("Successfully connected to the database!");
                System.out.println("Database: " + conn.getCatalog());
                System.out.println("Auto-commit: " + conn.getAutoCommit());
                System.out.println("Connection is valid: " + conn.isValid(5));
            }
        } catch (ClassNotFoundException e) {
            System.err.println("Error: MySQL JDBC Driver not found!");
            e.printStackTrace();
        } catch (SQLException e) {
            System.err.println("Error connecting to the database:");
            System.err.println("SQL State: " + e.getSQLState());
            System.err.println("Error Code: " + e.getErrorCode());
            System.err.println("Message: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
