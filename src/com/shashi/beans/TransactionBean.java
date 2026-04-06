package com.shashi.beans;

import java.io.Serializable;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;

import com.shashi.utility.IDUtil;

@SuppressWarnings("serial")
public class TransactionBean implements Serializable {

    private String transid;       // Primary key
    private String username;      // Foreign key to user table
    private Timestamp time;       // Transaction timestamp
    private BigDecimal amount;    // Transaction amount (using BigDecimal for precision)


    public TransactionBean() {
        super();
        this.transid = IDUtil.generateTransId();
        this.time = new Timestamp(System.currentTimeMillis());
    }

    public TransactionBean(String username, BigDecimal amount) {
        this();
        this.username = username;
        this.amount = amount;
    }

    public TransactionBean(String transid, String username, BigDecimal amount) {
        this();
        this.transid = transid;
        this.username = username;
        this.amount = amount;
    }

    public TransactionBean(String transid, String username, Timestamp time, BigDecimal amount) {
        super();
        this.transid = transid;
        this.username = username;
        this.time = time;
        this.amount = amount;
    }

    // Getters and Setters
    public String getTransid() {
        return transid;
    }

    public void setTransid(String transid) {
        this.transid = transid;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public Timestamp getTime() {
        return time;
    }

    public void setTime(Timestamp time) {
        this.time = time;
    }

    public BigDecimal getAmount() {
        return amount;
    }

    public void setAmount(BigDecimal amount) {
        this.amount = amount;
    }
    
    // For backward compatibility
    public String getTransactionId() {
        return transid;
    }

    public void setTransactionId(String transactionId) {
        this.transid = transactionId;
    }
    
    public String getUserName() {
        return username;
    }

    public void setUserName(String userName) {
        this.username = userName;
    }
    
    public Timestamp getTransDateTime() {
        return time;
    }

    public void setTransDateTime(Timestamp transDateTime) {
        this.time = transDateTime;
    }
    
    public double getTransAmount() {
        return amount != null ? amount.doubleValue() : 0.0;
    }

    public void setTransAmount(double transAmount) {
        this.amount = BigDecimal.valueOf(transAmount);
    }
}
