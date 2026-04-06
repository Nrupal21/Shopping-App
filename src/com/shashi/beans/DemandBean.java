package com.shashi.beans;

import java.io.Serializable;

@SuppressWarnings("serial")
public class DemandBean implements Serializable {

    private String username;      // Primary key part 1, foreign key to user table
    private String prodid;       // Primary key part 2, foreign key to product table
    private int demand_qty;      // Quantity of product in demand

    public DemandBean() {
    }

    public DemandBean(String username, String prodid, int demand_qty) {
        this.username = username;
        this.prodid = prodid;
        this.demand_qty = demand_qty;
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

    public int getDemand_qty() {
        return demand_qty;
    }

    public void setDemand_qty(int demand_qty) {
        this.demand_qty = demand_qty;
    }
    
    // For backward compatibility
    public String getUserName() {
        return username;
    }

    public void setUserName(String userName) {
        this.username = userName;
    }
    
    public String getProdId() {
        return prodid;
    }

    public void setProdId(String prodId) {
        this.prodid = prodId;
    }
    
    public int getDemandQty() {
        return demand_qty;
    }

    public void setDemandQty(int demandQty) {
        this.demand_qty = demandQty;
    }
}
