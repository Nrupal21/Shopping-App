package com.shashi.beans;

import java.io.Serializable;
import java.math.BigDecimal;

@SuppressWarnings("serial")
public class OrderBean implements Serializable {

    private String orderid;  // Primary key part 1
    private String username; // Foreign key to user table
    private String prodid;   // Primary key part 2, foreign key to product table
    private int quantity;
    private BigDecimal amount;  // Changed from Double to BigDecimal for precision
    private int shipped;

    public OrderBean() {
        super();
    }

    public OrderBean(String orderid, String username, String prodid, int quantity, BigDecimal amount) {
        super();
        this.orderid = orderid;
        this.username = username;
        this.prodid = prodid;
        this.quantity = quantity;
        this.amount = amount;
        this.shipped = 0;
    }

    public OrderBean(String orderid, String username, String prodid, int quantity, BigDecimal amount, int shipped) {
        super();
        this.orderid = orderid;
        this.username = username;
        this.prodid = prodid;
        this.quantity = quantity;
        this.amount = amount;
        this.shipped = shipped;
    }

    // Getters and Setters
    public String getOrderid() {
        return orderid;
    }

    public void setOrderid(String orderid) {
        this.orderid = orderid;
    }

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

    public BigDecimal getAmount() {
        return amount;
    }

    public void setAmount(BigDecimal amount) {
        this.amount = amount;
    }
    
    // For backward compatibility
    public void setAmount(Double amount) {
        if (amount != null) {
            this.amount = BigDecimal.valueOf(amount);
        }
    }

    public int getShipped() {
        return shipped;
    }

    public void setShipped(int shipped) {
        this.shipped = shipped;
    }
    
    // For backward compatibility
    public String getTransactionId() {
        return orderid;
    }

    public void setTransactionId(String transactionId) {
        this.orderid = transactionId;
    }
    
    // For backward compatibility
    public String getProductId() {
        return prodid;
    }

    public void setProductId(String productId) {
        this.prodid = productId;
    }
}
