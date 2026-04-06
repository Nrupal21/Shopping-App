package com.shashi.service.impl;

import java.io.InputStream;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.shashi.beans.DemandBean;
import com.shashi.beans.ProductBean;
import com.shashi.service.ProductService;
import com.shashi.utility.DBUtil;
import com.shashi.utility.IDUtil;
import com.shashi.utility.MailMessage;

public class ProductServiceImpl implements ProductService {

	@Override
	public String addProduct(String prodName, String prodType, String prodInfo, double prodPrice, int prodQuantity,
			InputStream prodImage) {
		String status = null;
		String prodId = IDUtil.generateId();

		ProductBean product = new ProductBean();
		product.setPid(prodId);
		product.setPname(prodName);
		product.setPtype(prodType);
		product.setPinfo(prodInfo);
		product.setPprice(BigDecimal.valueOf(prodPrice));
		product.setPquantity(prodQuantity);
		product.setPimage(prodImage);

		status = addProduct(product);

		return status;
	}

	@Override
	public String addProduct(ProductBean product) {
		String status = "Product Registration Failed!";

		if (product.getPid() == null)
			product.setPid(IDUtil.generateId());

		Connection con = DBUtil.provideConnection();

		PreparedStatement ps = null;

		try {
			ps = con.prepareStatement("insert into product values(?,?,?,?,?,?,?);");
			ps.setString(1, product.getPid());
			ps.setString(2, product.getPname());
			ps.setString(3, product.getPtype());
			ps.setString(4, product.getPinfo());
			ps.setBigDecimal(5, product.getPprice());
			ps.setInt(6, product.getPquantity());
			ps.setBlob(7, product.getPimage());

			int k = ps.executeUpdate();

			if (k > 0) {

				status = "Product Added Successfully with Product Id: " + product.getPid();

			} else {

				status = "Product Updation Failed!";
			}

		} catch (SQLException e) {
			status = "Error: " + e.getMessage();
			e.printStackTrace();
		}

		DBUtil.closeConnection(con);
		DBUtil.closeConnection(ps);

		return status;
	}

	@Override
	public String removeProduct(String prodId) {
		String status = "Product Removal Failed!";

		Connection con = DBUtil.provideConnection();

		PreparedStatement ps = null;
		PreparedStatement ps2 = null;

		try {
			ps = con.prepareStatement("delete from product where pid=?");
			ps.setString(1, prodId);

			int k = ps.executeUpdate();

			if (k > 0) {
				status = "Product Removed Successfully!";

				ps2 = con.prepareStatement("delete from usercart where prodid=?");

				ps2.setString(1, prodId);

				ps2.executeUpdate();

			}

		} catch (SQLException e) {
			status = "Error: " + e.getMessage();
			e.printStackTrace();
		}

		DBUtil.closeConnection(con);
		DBUtil.closeConnection(ps);
		DBUtil.closeConnection(ps2);

		return status;
	}

	@Override
	public String updateProduct(ProductBean prevProduct, ProductBean updatedProduct) {
		String status = "Product Updation Failed!";

		if (!prevProduct.getPid().equals(updatedProduct.getPid())) {
			status = "Both Products are Different, Updation Failed!";
			return status;
		}

		String prevProductId = prevProduct.getPid();
		int prevQuantity = getProductQuantity(prevProductId);
		Connection con = DBUtil.provideConnection();
		PreparedStatement ps = null;

		try {
			// Check if we're updating with or without image
			boolean updateWithImage = updatedProduct.getPimage() != null;
			String query = "update product set pname=?, ptype=?, pinfo=?, pprice=?, pquantity=" +
					(updateWithImage ? ", image=?" : "") + " where pid=?";

			ps = con.prepareStatement(query);

			// Set common parameters
			ps.setString(1, updatedProduct.getPname());
			ps.setString(2, updatedProduct.getPtype());
			ps.setString(3, updatedProduct.getPinfo());
			ps.setBigDecimal(4, updatedProduct.getPprice());
			ps.setInt(5, updatedProduct.getPquantity());

			// Set image parameter if updating with image
			if (updateWithImage) {
				ps.setBlob(6, updatedProduct.getPimage());
				ps.setString(7, prevProductId);
			} else {
				ps.setString(6, prevProductId);
			}

			int k = ps.executeUpdate();

			if (k > 0) {
				status = "Product Updated Successfully!";
				
				// Check if we need to notify users who were waiting for this product
				if (prevQuantity == 0 && updatedProduct.getPquantity() > 0) {
					List<DemandBean> demandList = new DemandServiceImpl().haveDemanded(prevProductId);

					for (DemandBean demand : demandList) {
						String userFName = new UserServiceImpl().getFName(demand.getUserName());
						try {
							MailMessage.productAvailableNow(demand.getUserName(), userFName, 
									updatedProduct.getPname(), prevProductId);
						} catch (Exception e) {
							System.out.println("Mail Sending Failed: " + e.getMessage());
						}
						boolean flag = new DemandServiceImpl().removeProduct(demand.getUserName(), prevProductId);

						if (flag) {
							status += " And Mail Sent to the customers who were waiting for this product!";
						}
					}
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
			status = "Error: " + e.getMessage();
		} finally {
			DBUtil.closeConnection(con);
			DBUtil.closeConnection(ps);
		}

		return status;
	}

	@Override
	public String updateProductPrice(String prodId, double updatedPrice) {
		String status = "Price Updation Failed!";

		Connection con = DBUtil.provideConnection();

		PreparedStatement ps = null;

		try {
			ps = con.prepareStatement("update product set pprice=? where pid=?");

			ps.setDouble(1, updatedPrice);
			ps.setString(2, prodId);

			int k = ps.executeUpdate();

			if (k > 0)
				status = "Price Updated Successfully!";
		} catch (SQLException e) {
			status = "Error: " + e.getMessage();
			e.printStackTrace();
		}

		DBUtil.closeConnection(con);
		DBUtil.closeConnection(ps);

		return status;
	}

	@Override
	public List<ProductBean> getAllProducts() {
		List<ProductBean> products = new ArrayList<ProductBean>();

		Connection con = DBUtil.provideConnection();

		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			ps = con.prepareStatement("select * from product");

			rs = ps.executeQuery();

			while (rs.next()) {

				ProductBean product = new ProductBean();

				product.setPid(rs.getString(1));
				product.setPname(rs.getString(2));
				product.setPtype(rs.getString(3));
				product.setPinfo(rs.getString(4));
				product.setPprice(rs.getBigDecimal(5));
				product.setPquantity(rs.getInt(6));
				product.setPimage(rs.getBinaryStream(7));

				products.add(product);

			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		DBUtil.closeConnection(con);
		DBUtil.closeConnection(ps);
		DBUtil.closeConnection(rs);

		return products;
	}

	@Override
	public List<ProductBean> getAllProductsByType(String type) {
		List<ProductBean> products = new ArrayList<ProductBean>();

		Connection con = DBUtil.provideConnection();

		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			ps = con.prepareStatement("SELECT * FROM `shopping-cart`.product where lower(ptype) like ?;");
			ps.setString(1, "%" + type + "%");
			rs = ps.executeQuery();

			while (rs.next()) {

				ProductBean product = new ProductBean();

				product.setPid(rs.getString(1));
				product.setPname(rs.getString(2));
				product.setPtype(rs.getString(3));
				product.setPinfo(rs.getString(4));
				product.setPprice(rs.getBigDecimal(5));
				product.setPquantity(rs.getInt(6));
				product.setPimage(rs.getBinaryStream(7));

				products.add(product);

			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		DBUtil.closeConnection(con);
		DBUtil.closeConnection(ps);
		DBUtil.closeConnection(rs);

		return products;
	}

	@Override
	public List<ProductBean> searchAllProducts(String search) {
		List<ProductBean> products = new ArrayList<ProductBean>();

		Connection con = DBUtil.provideConnection();

		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			ps = con.prepareStatement(
					"SELECT * FROM `shopping-cart`.product where lower(ptype) like ? or lower(pname) like ? or lower(pinfo) like ?");
			search = "%" + search + "%";
			ps.setString(1, search);
			ps.setString(2, search);
			ps.setString(3, search);
			rs = ps.executeQuery();

			while (rs.next()) {

				ProductBean product = new ProductBean();

				product.setPid(rs.getString(1));
				product.setPname(rs.getString(2));
				product.setPtype(rs.getString(3));
				product.setPinfo(rs.getString(4));
				product.setPprice(rs.getBigDecimal(5));
				product.setPquantity(rs.getInt(6));
				product.setPimage(rs.getBinaryStream(7));

				products.add(product);

			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		DBUtil.closeConnection(con);
		DBUtil.closeConnection(ps);
		DBUtil.closeConnection(rs);

		return products;
	}

	@Override
	public byte[] getImage(String prodId) {
		byte[] image = null;

		Connection con = DBUtil.provideConnection();

		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			ps = con.prepareStatement("select image from product where  pid=?");

			ps.setString(1, prodId);

			rs = ps.executeQuery();

			if (rs.next())
				image = rs.getBytes("image");

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		DBUtil.closeConnection(con);
		DBUtil.closeConnection(ps);
		DBUtil.closeConnection(rs);

		return image;
	}

	@Override
	public ProductBean getProductDetails(String prodId) {
		ProductBean product = null;

		Connection con = DBUtil.provideConnection();

		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			ps = con.prepareStatement("select * from product where pid=?");

			ps.setString(1, prodId);
			rs = ps.executeQuery();

			if (rs.next()) {
				product = new ProductBean();
				product.setPid(rs.getString(1));
				product.setPname(rs.getString(2));
				product.setPtype(rs.getString(3));
				product.setPinfo(rs.getString(4));
				product.setPprice(rs.getBigDecimal(5));
				product.setPquantity(rs.getInt(6));
				product.setPimage(rs.getBinaryStream(7));
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		DBUtil.closeConnection(con);
		DBUtil.closeConnection(ps);

		return product;
	}

	@Override
	public String updateProductWithoutImage(String prevProductId, ProductBean updatedProduct) {
		String status = "Product Updation Failed!";

		if (!prevProductId.equals(updatedProduct.getPid())) {
			status = "Both Products are Different, Updation Failed!";
			return status;
		}

		int prevQuantity = new ProductServiceImpl().getProductQuantity(prevProductId);
		Connection con = DBUtil.provideConnection();

		PreparedStatement ps = null;

		try {
			ps = con.prepareStatement("update product set pname=?,ptype=?,pinfo=?,pprice=?,pquantity=? where pid=?");

			ps.setString(1, updatedProduct.getPname());
			ps.setString(2, updatedProduct.getPtype());
			ps.setString(3, updatedProduct.getPinfo());
			ps.setBigDecimal(4, updatedProduct.getPprice());
			ps.setInt(5, updatedProduct.getPquantity());
			ps.setString(6, prevProductId);

			int k = ps.executeUpdate();
			if ((k > 0) && (prevQuantity < updatedProduct.getPquantity())) {
				status = "Product Updated Successfully!";
				List<DemandBean> demandList = new DemandServiceImpl().haveDemanded(prevProductId);

				for (DemandBean demand : demandList) {
					String userFName = new UserServiceImpl().getFName(demand.getUserName());
					try {
						MailMessage.productAvailableNow(demand.getUserName(), userFName, updatedProduct.getPname(),
								prevProductId);
					} catch (Exception e) {
						System.out.println("Mail Sending Failed: " + e.getMessage());
					}
					boolean flag = new DemandServiceImpl().removeProduct(demand.getUserName(), prevProductId);

					if (flag)
						status += " And Mail Send to the customers who were waiting for this product!";
				}
			} else if (k > 0)
				status = "Product Updated Successfully!";
			else
				status = "Product Not available in the store!";

		} catch (SQLException e) {
			e.printStackTrace();
		}

		DBUtil.closeConnection(con);
		DBUtil.closeConnection(ps);

		return status;
	}



	@Override
	public double getProductPrice(String prodId) {
		double price = 0;

		Connection con = DBUtil.provideConnection();

		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			ps = con.prepareStatement("select * from product where pid=?");

			ps.setString(1, prodId);
			rs = ps.executeQuery();

			if (rs.next()) {
				price = rs.getDouble("pprice");
			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		DBUtil.closeConnection(con);
		DBUtil.closeConnection(ps);

		return price;
	}

	@Override
	public boolean sellNProduct(String prodId, int n) {
		boolean flag = false;

		Connection con = DBUtil.provideConnection();

		PreparedStatement ps = null;

		try {

			ps = con.prepareStatement("update product set pquantity=(pquantity - ?) where pid=?");

			ps.setInt(1, n);

			ps.setString(2, prodId);

			int k = ps.executeUpdate();

			if (k > 0)
				flag = true;
		} catch (SQLException e) {
			flag = false;
			e.printStackTrace();
		}

		DBUtil.closeConnection(con);
		DBUtil.closeConnection(ps);

		return flag;
	}

	@Override
	public int getProductQuantity(String prodId) {

		int quantity = 0;

		Connection con = DBUtil.provideConnection();

		PreparedStatement ps = null;
		ResultSet rs = null;

		try {
			ps = con.prepareStatement("select * from product where pid=?");

			ps.setString(1, prodId);
			rs = ps.executeQuery();

			if (rs.next()) {
				quantity = rs.getInt("pquantity");
			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		DBUtil.closeConnection(con);
		DBUtil.closeConnection(ps);

		return quantity;
	}

}
