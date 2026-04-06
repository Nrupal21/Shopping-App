package com.shashi.utility;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ResourceBundle;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DBUtil {
    private static final Logger LOGGER = Logger.getLogger(DBUtil.class.getName());
    private static final ConcurrentMap<Thread, Connection> CONNECTION_POOL = new ConcurrentHashMap<>();
    private static ResourceBundle rb;
    
    static {
        try {
            rb = ResourceBundle.getBundle("application");
            String driverName = rb.getString("db.driverName");
            Class.forName(driverName);
        } catch (ClassNotFoundException e) {
            LOGGER.log(Level.SEVERE, "Database driver not found", e);
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Error initializing database", e);
        }
    }

    // Private constructor to prevent instantiation
    private DBUtil() {
    }

	/**
     * Provides a database connection from the pool or creates a new one if needed
     * 
     * @return A valid database connection
     */
    public static Connection provideConnection() {
        // Check if current thread already has a connection
        Thread currentThread = Thread.currentThread();
        Connection connection = CONNECTION_POOL.get(currentThread);
        
        try {
            // Validate existing connection or create a new one
            if (connection == null || connection.isClosed()) {
                String connectionString = rb.getString("db.connectionString");
                String username = rb.getString("db.username");
                String password = rb.getString("db.password");
                
                connection = DriverManager.getConnection(connectionString, username, password);
                connection.setAutoCommit(true);
                
                // Store connection in pool
                CONNECTION_POOL.put(currentThread, connection);
                LOGGER.log(Level.FINE, "Created new database connection for thread");
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Error providing database connection", e);
        }
        
        return connection;
	}

	/**
     * Closes the database connection and removes it from the connection pool
     * 
     * @param con The connection to close
     */
    public static void closeConnection(Connection con) {
        if (con != null) {
            try {
                if (!con.isClosed()) {
                    // Remove from connection pool first
                    CONNECTION_POOL.values().remove(con);
                    con.close();
                    LOGGER.log(Level.FINE, "Closed database connection");
                }
            } catch (SQLException e) {
                LOGGER.log(Level.WARNING, "Error closing database connection", e);
            }
        }
    }

	/**
     * Safely closes a ResultSet
     * 
     * @param rs The ResultSet to close
     */
    public static void closeConnection(ResultSet rs) {
        if (rs != null) {
            try {
                if (!rs.isClosed()) {
                    rs.close();
                }
            } catch (SQLException e) {
                LOGGER.log(Level.WARNING, "Error closing ResultSet", e);
            }
        }
    }

	/**
     * Safely closes a PreparedStatement
     * 
     * @param ps The PreparedStatement to close
     */
    public static void closeConnection(PreparedStatement ps) {
        if (ps != null) {
            try {
                if (!ps.isClosed()) {
                    ps.close();
                }
            } catch (SQLException e) {
                LOGGER.log(Level.WARNING, "Error closing PreparedStatement", e);
            }
        }
    }
    
    /**
     * Closes all resources in the correct order
     * 
     * @param rs ResultSet to close
     * @param ps PreparedStatement to close
     * @param conn Connection to close
     */
    public static void closeAll(ResultSet rs, PreparedStatement ps, Connection conn) {
        closeConnection(rs);
        closeConnection(ps);
        closeConnection(conn);
    }
}
