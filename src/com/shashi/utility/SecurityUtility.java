package com.shashi.utility;

import org.mindrot.jbcrypt.BCrypt;

/**
 * Utility class for security operations like password hashing and verification
 */
public class SecurityUtility {
    
    private static final int LOG_ROUNDS = 12;
    
    /**
     * Hashes a password using BCrypt
     * 
     * @param plainTextPassword The password to hash
     * @return The hashed password
     */
    public static String hashPassword(String plainTextPassword) {
        return BCrypt.hashpw(plainTextPassword, BCrypt.gensalt(LOG_ROUNDS));
    }
    
    /**
     * Verifies a password against a hashed password
     * 
     * @param plainTextPassword The password to verify
     * @param hashedPassword The hashed password to check against
     * @return True if the password matches, false otherwise
     */
    public static boolean verifyPassword(String plainTextPassword, String hashedPassword) {
        return BCrypt.checkpw(plainTextPassword, hashedPassword);
    }
}
