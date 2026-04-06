package com.shashi.beans;

import java.io.Serializable;

@SuppressWarnings("serial")
public class CartBean implements Serializable {

    private String username;  // Primary key part 1, foreign key to user table
    private String prodid;    // Primary key part 2, foreign key to product table
    private int quantity;     // Quantity of the product in the cart

    public CartBean() {
    }

    public CartBean(String username, String prodid, int quantity) {
        this.username = username;
        this.prodid = prodid;
        this.quantity = quantity;
    }

    // Getters and Setters
    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getProdid() {
        return prodid;
    }

    public void setProdid(String prodid) {
        this.prodid = prodid;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
    
    // For backward compatibility
    public String getUserId() {
        return username;
    }

    public void setUserId(String userId) {
        this.username = userId;
    }
    
    // For backward compatibility
    public String getProdId() {
        return prodid;
    }

    public void setProdId(String prodId) {
        this.prodid = prodId;
    }
}
