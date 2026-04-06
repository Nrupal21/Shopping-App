<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.shashi.beans.*, java.util.*, java.util.UUID"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Add Product - ShopEasy Admin</title>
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
<link rel="stylesheet" href="css/changes.css">
</head>
<body style="background-color: #E6F9E6;">
	<%
	/* Checking the user credentials */
	String userType = (String) session.getAttribute("usertype");
	String userName = (String) session.getAttribute("username");
	String password = (String) session.getAttribute("password");

	if (userType == null || !userType.equals("admin")) {

		response.sendRedirect("login.jsp?message=Access Denied, Login as admin!!");

	}

	else if (userName == null || password == null) {

		response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");

	}
	%>

	<jsp:include page="header.jsp" />

	<%
	String message = request.getParameter("message");
	%>
	<div class="container">
		<div class="row"
			style="margin-top: 5px; margin-left: 2px; margin-right: 2px;">
			<form action="./AddProductSrv" method="post"
				enctype="multipart/form-data" class="col-md-6 col-md-offset-3"
				style="border: 2px solid black; border-radius: 10px; background-color: #FFE5CC; padding: 10px;">
				<div style="font-weight: bold;" class="text-center">
					<h2 style="color: green;">Product Addition Form</h2>
					<%
					if (message != null) {
					%>
					<p style="color: blue;">
						<%=message%>
					</p>
					<%
					}
					%>
				</div>
				<div></div>
					<!-- Product ID (Auto-generated) -->
					<div class="form-group" style="display: none;">
						<label for="pid">Product ID</label>
						<input type="text" class="form-control" id="pid" name="pid" 
							value="P<%= UUID.randomUUID().toString().substring(0, 6).toUpperCase() %>" readonly>
					</div>

					<!-- Product Name -->
					<div class="form-group">
						<label for="pname">Product Name</label>
						<input type="text" placeholder="Enter Product Name" name="pname" 
							class="form-control" id="pname" required maxlength="100">
					</div>

					<!-- Product Type -->
					<div class="form-group">
						<label for="ptype">Product Type</label>
						<select name="ptype" id="ptype" class="form-control" required>
							<option value="Electronics">Electronics</option>
							<option value="Clothing">Clothing</option>
							<option value="Home">Home & Kitchen</option>
							<option value="Books">Books</option>
							<option value="Sports">Sports & Outdoors</option>
							<option value="Beauty">Beauty & Personal Care</option>
							<option value="Other">Other</option>
						</select>
					</div>

					<!-- Product Description -->
					<div class="form-group">
						<label for="pinfo">Product Description</label>
						<textarea name="pinfo" class="form-control" id="pinfo" 
							required maxlength="350" rows="3"></textarea>
					</div>

					<div class="row">
						<!-- Product Price -->
						<div class="col-md-6 form-group">
							<label for="pprice">Unit Price ($)</label>
							<input type="number" step="0.01" min="0" placeholder="0.00" 
								name="pprice" class="form-control" id="pprice" required>
						</div>

						<!-- Product Quantity -->
						<div class="col-md-6 form-group">
							<label for="pquantity">Stock Quantity</label>
							<input type="number" min="0" placeholder="0" name="pquantity"
								class="form-control" id="pquantity" required>
						</div>
					</div>

					<!-- Product Image -->
					<div class="form-group">
						<label for="image">Product Image</label>
						<input type="file" name="image" class="form-control-file" 
							id="image" accept="image/*" required>
						<small class="form-text text-muted">
							Please upload a high-quality image of the product
						</small>
					</div>
				<div class="row">
					<div class="col-md-6 text-center" style="margin-bottom: 2px;">
						<button type="reset" class="btn btn-danger">Reset</button>
					</div>
					<div class="col-md-6 text-center">
						<button type="submit" class="btn btn-success">Add Product</button>
					</div>
				</div>
			</form>
		</div>
	</div>

	<%@ include file="footer.html"%>
</body>
</html>