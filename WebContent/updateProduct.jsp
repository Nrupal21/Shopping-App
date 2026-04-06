<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.shashi.service.impl.*, com.shashi.service.*, com.shashi.beans.*, java.util.*, javax.servlet.ServletOutputStream, java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<title>Update Product - ShopEasy Admin</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
      tailwind.config = {
        theme: {
          extend: {
            colors: {
              primary: '#000000',
              secondary: '#2E933C',
              accent: '#F2E94E',
            },
            fontFamily: {
              sans: ['Inter', 'sans-serif'],
            },
          }
        }
      }
    </script>
    <!-- Inter Font -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
    <link rel="stylesheet" href="css/changes.css">
</head>
<body style="background-color: #E6F9E6;">
	<%
	/* Checking the user credentials */
	String utype = (String) session.getAttribute("usertype");
	String uname = (String) session.getAttribute("username");
	String pwd = (String) session.getAttribute("password");
	String prodid = request.getParameter("pid");
	if (prodid == null) {
		response.sendRedirect("adminViewProduct.jsp?message=Product ID is required");
		return;
	}
	
	ProductService productService = new ProductServiceImpl();
	ProductBean product = productService.getProductDetails(prodid);
	if (product == null) {
		response.sendRedirect("adminViewProduct.jsp?message=Product not found");
		return;
	} else if (utype == null || !utype.equals("admin")) {
		response.sendRedirect("login.jsp?message=Access Denied, Login as admin!!");
		return;
	} else if (uname == null || pwd == null) {
		response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
		return;
	}
	
	String message = request.getParameter("message");
	%>

	<jsp:include page="header.jsp" />
	<div class="container">
    <div class="row" style="margin-top: 20px; margin-left: 2px; margin-right: 2px;">
        <form action="./ProductSrv?action=edit" method="post" enctype="multipart/form-data" class="col-md-6 col-md-offset-3"
            style="border: 2px solid black; border-radius: 10px; background-color: #FFE5CC; padding: 10px;">
            <div style="font-weight: bold;" class="text-center">
                <h2 style="color: green;">Update Product</h2>
                <div class="text-center">
                    <img src="./ShowImage?pid=<%=product.getProdId()%>" alt="Product Image" 
                         style="max-width: 200px; max-height: 200px; margin: 10px auto; display: block; border: 1px solid #ddd; padding: 5px; background: white;">
                </div>
                <% if (message != null) { %>
                    <p style="color: blue;"><%=message%></p>
                <% } %>
            </div>
            
            <!-- Hidden Product ID -->
            <input type="hidden" name="pid" value="<%=product.getProdId()%>">
            
            <!-- Product Name -->
            <div class="form-group">
                <label for="pname">Product Name</label>
                <input type="text" class="form-control" id="pname" name="pname" 
                       value="<%=product.getProdName()%>" required maxlength="100">
            </div>
            
            <!-- Product Type -->
            <div class="form-group">
                <label for="ptype">Product Type</label>
                <select name="ptype" id="ptype" class="form-control" required>
                    <option value="Electronics" <%= "Electronics".equals(product.getProdType()) ? "selected" : "" %>>Electronics</option>
                    <option value="Clothing" <%= "Clothing".equals(product.getProdType()) ? "selected" : "" %>>Clothing</option>
                    <option value="Home" <%= "Home".equals(product.getProdType()) ? "selected" : "" %>>Home & Kitchen</option>
                    <option value="Books" <%= "Books".equals(product.getProdType()) ? "selected" : "" %>>Books</option>
                    <option value="Sports" <%= "Sports".equals(product.getProdType()) ? "selected" : "" %>>Sports & Outdoors</option>
                    <option value="Beauty" <%= "Beauty".equals(product.getProdType()) ? "selected" : "" %>>Beauty & Personal Care</option>
                    <option value="Other" <%= "Other".equals(product.getProdType()) ? "selected" : "" %>>Other</option>
                </select>
            </div>
            
            <!-- Product Description -->
            <div class="form-group">
                <label for="pinfo">Product Description</label>
                <textarea name="pinfo" class="form-control" id="pinfo" 
                          required maxlength="350" rows="3"><%=product.getProdInfo()%></textarea>
            </div>
            
            <div class="row">
                <!-- Product Price -->
                <div class="col-md-6 form-group">
                    <label for="pprice">Unit Price ($)</label>
                    <input type="number" step="0.01" min="0" class="form-control" 
                           id="pprice" name="pprice" value="<%=product.getProdPrice()%>" required>
                </div>
                
                <!-- Product Quantity -->
                <div class="col-md-6 form-group">
                    <label for="pquantity">Stock Quantity</label>
                    <input type="number" min="0" class="form-control" 
                           id="pquantity" name="pquantity" value="<%=product.getProdQuantity()%>" required>
                </div>
            </div>
            
            <!-- Product Image -->
            <div class="form-group">
                <label for="image">Update Product Image (Leave empty to keep current image)</label>
                <input type="file" name="image" class="form-control-file" id="image" accept="image/*">
                <small class="form-text text-muted">
                    Current image will be kept if no new image is selected
                </small>
            </div>
            
            <!-- Form Actions -->
            <div class="row">
                <div class="col-md-6 text-center" style="margin-bottom: 2px;">
                    <a href="adminViewProduct.jsp" class="btn btn-danger">Cancel</a>
                </div>
                <div class="col-md-6 text-center">
                    <button type="submit" class="btn btn-success">Update Product</button>
                </div>
            </div>
				</div>
			</form>
		</div>
	</div>

	<%@ include file="footer.html"%>
</body>
</html>