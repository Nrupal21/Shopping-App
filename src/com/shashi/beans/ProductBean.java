package com.shashi.beans;

import java.io.InputStream;
import java.io.Serializable;
import java.math.BigDecimal;

@SuppressWarnings("serial")
public class ProductBean implements Serializable {

	public ProductBean() {
	}

	private String pid;  // Changed from prodId to match database column
	private String pname;  // Changed from prodName
	private String ptype;  // Changed from prodType
	private String pinfo;  // Changed from prodInfo
	private BigDecimal pprice;  // Changed from prodPrice and type to BigDecimal
	private int pquantity;  // Changed from prodQuantity
	private InputStream pimage;  // Changed from prodImage

	public ProductBean(String pid, String pname, String ptype, String pinfo, BigDecimal pprice,
			int pquantity, InputStream pimage) {
		super();
		this.pid = pid;
		this.pname = pname;
		this.ptype = ptype;
		this.pinfo = pinfo;
		this.pprice = pprice;
		this.pquantity = pquantity;
		this.pimage = pimage;
	}

	// For backward compatibility
	public ProductBean(String pid, String pname, String ptype, String pinfo, double pprice,
			int pquantity, InputStream pimage) {
		this(pid, pname, ptype, pinfo, BigDecimal.valueOf(pprice), pquantity, pimage);
	}

	public String getPid() {
		return pid;
	}

	public void setPid(String pid) {
		this.pid = pid;
	}

	public String getPname() {
		return pname;
	}

	public void setPname(String pname) {
		this.pname = pname;
	}

	public String getPtype() {
		return ptype;
	}

	public void setPtype(String ptype) {
		this.ptype = ptype;
	}

	public String getPinfo() {
		return pinfo;
	}

	public void setPinfo(String pinfo) {
		this.pinfo = pinfo;
	}

	public BigDecimal getPprice() {
		return pprice;
	}

	public void setPprice(BigDecimal pprice) {
		this.pprice = pprice;
	}

	// For backward compatibility
	public double getProdPrice() {
		return pprice != null ? pprice.doubleValue() : 0.0;
	}

	public int getPquantity() {
		return pquantity;
	}

	public void setPquantity(int pquantity) {
		this.pquantity = pquantity;
	}

	public InputStream getPimage() {
		return pimage;
	}

	public void setPimage(InputStream pimage) {
		this.pimage = pimage;
	}

	// For backward compatibility
	public InputStream getProdImage() {
		return pimage;
	}

}
