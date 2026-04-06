<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="com.shashi.service.impl.*, com.shashi.service.*,com.shashi.beans.*,java.util.*,javax.servlet.ServletOutputStream,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<title>Admin - View Products | ShopEasy</title>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
<style>
    .product-card {
        transition: transform 0.2s, box-shadow 0.2s;
    }
    .product-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
    }
    .product-image {
        height: 180px;
        object-fit: contain;
        background-color: #f8fafc;
        padding: 1rem;
        border-radius: 0.5rem;
    }
</style>
</head>
<body class="bg-gray-50" onload="checkForMessage()">

	<%
	try {
		/* Checking the user credentials */
		String userName = (String) session.getAttribute("username");
		String password = (String) session.getAttribute("password");
		String userType = (String) session.getAttribute("usertype");

		// Debug logging
		System.out.println("Admin view page - Session info - Username: " + userName + ", UserType: " + userType);

		if (userType == null || !userType.equals("admin")) {
			System.out.println("Access denied - Invalid user type: " + userType);
			session.invalidate();
			response.sendRedirect(request.getContextPath() + "/login.jsp?message=Access+Denied%2C+Login+as+admin%21%21");
			return;
		}

		if (userName == null || password == null) {
			System.out.println("Session expired - Missing credentials");
			session.invalidate();
			response.sendRedirect(request.getContextPath() + "/login.jsp?message=Session+Expired%2C+Login+Again%21%21");
			return;
		}
		
		// Load products
		ProductServiceImpl prodDao = new ProductServiceImpl();
		List<ProductBean> products = new ArrayList<ProductBean>();
	} catch (Exception e) {
		System.err.println("Error in admin view page: " + e.getMessage());
		e.printStackTrace();
		response.sendRedirect(request.getContextPath() + "/login.jsp?message=An+error+occurred.+Please+login+again.");
		return;
	}

	String search = request.getParameter("search");
	String type = request.getParameter("type");
	String message = "All Products";
	if (search != null) {
		products = prodDao.searchAllProducts(search);
		message = "Showing Results for '" + search + "'";
	} else if (type != null) {
		products = prodDao.getAllProductsByType(type);
		message = "Showing Results for '" + type + "'";
	} else {
		products = prodDao.getAllProducts();
	}
	if (products.isEmpty()) {
		message = "No items found for the search '" + (search != null ? search : type) + "'";
		products = prodDao.getAllProducts();
	}
	%>



	<jsp:include page="header.jsp" />

	<div class="container mx-auto px-4 py-8">
        <!-- Page Header -->
        <div class="flex justify-between items-center mb-8">
            <h1 class="text-2xl md:text-3xl font-bold text-gray-800">Product Management</h1>
            <a href="addProduct.jsp" class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg flex items-center">
                <i class="fas fa-plus mr-2"></i> Add New Product
            </a>
        </div>
        
        <!-- Search and Filter -->
        <div class="bg-white rounded-lg shadow p-4 mb-8">
            <div class="flex flex-col md:flex-row md:items-center md:justify-between gap-4">
                <div class="text-lg font-semibold text-gray-700">
                    <i class="fas fa-boxes mr-2 text-blue-600"></i> <%=message%>
                </div>
                <form method="get" action="adminViewProduct.jsp" class="flex gap-2">
                    <select name="type" class="px-4 py-2 border rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent">
                        <option value="">All Categories</option>
                        <option value="Electronics" <%= "Electronics".equals(type) ? "selected" : "" %>>Electronics</option>
                        <option value="Clothing" <%= "Clothing".equals(type) ? "selected" : "" %>>Clothing</option>
                        <option value="Home" <%= "Home".equals(type) ? "selected" : "" %>>Home & Kitchen</option>
                        <option value="Books" <%= "Books".equals(type) ? "selected" : "" %>>Books</option>
                        <option value="Sports" <%= "Sports".equals(type) ? "selected" : "" %>>Sports & Outdoors</option>
                        <option value="Beauty" <%= "Beauty".equals(type) ? "selected" : "" %>>Beauty & Personal Care</option>
                        <option value="Other" <%= "Other".equals(type) ? "selected" : "" %>>Other</option>
                    </select>
                    <input type="text" name="search" placeholder="Search products..." 
                           value="<%= search != null ? search : "" %>"
                           class="px-4 py-2 border rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent">
                    <button type="submit" class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg">
                        <i class="fas fa-search"></i> Search
                    </button>
                </form>
            </div>
        </div>
        
        <!-- Products Grid -->
        <% if (!products.isEmpty()) { %>
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
                <% for (ProductBean product : products) { %>
                    <div class="bg-white rounded-xl shadow-md overflow-hidden product-card">
                        <div class="p-4">
                            <img src="./ShowImage?pid=<%=product.getProdId()%>" 
                                 alt="<%=product.getProdName()%>" 
                                 class="w-full product-image mb-4">
                            <div class="px-2">
                                <h3 class="text-lg font-semibold text-gray-800 mb-1">
                                    <%=product.getProdName()%>
                                    <span class="text-sm text-gray-500 font-normal">(#<%=product.getProdId()%>)</span>
                                </h3>
                                <p class="text-gray-600 text-sm mb-3 line-clamp-2">
                                    <%=product.getProdInfo()%>
                                </p>
                                <div class="flex items-center justify-between mb-4">
                                    <span class="text-xl font-bold text-blue-600">
                                        Rs.<%=product.getProdPrice()%>
                                    </span>
                                    <span class="text-sm text-gray-500">
                                        <i class="fas fa-cube mr-1"></i> <%=product.getProdType()%>
                                    </span>
                                </div>
                                <div class="flex flex-col sm:flex-row gap-2">
                                    <a href="updateProduct.jsp?pid=<%=product.getProdId()%>" 
                                       class="flex-1 bg-yellow-500 hover:bg-yellow-600 text-white text-center py-2 px-3 rounded-lg transition-colors">
                                        <i class="fas fa-edit mr-1"></i> Edit
                                    </a>
                                    <a href="./ProductSrv?action=delete&pid=<%=product.getProdId()%>" 
                                       onclick="return confirm('Are you sure you want to delete this product?');"
                                       class="flex-1 bg-red-500 hover:bg-red-600 text-white text-center py-2 px-3 rounded-lg transition-colors">
                                        <i class="fas fa-trash-alt mr-1"></i> Delete
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                <% } %>
            </div>
        <% } else { %>
            <div class="bg-white rounded-xl shadow p-8 text-center">
                <i class="fas fa-box-open text-5xl text-gray-300 mb-4"></i>
                <h3 class="text-xl font-medium text-gray-700 mb-2">No Products Found</h3>
                <p class="text-gray-500 mb-4">There are no products available at the moment.</p>
                <a href="addProduct.jsp" class="inline-block bg-blue-600 hover:bg-blue-700 text-white px-6 py-2 rounded-lg">
                    <i class="fas fa-plus mr-2"></i> Add New Product
                </a>
            </div>
        <% } %>
    </div>
	<!-- End of Product Items List -->

    <jsp:include page="footer.jsp" />
    
    <script src="https://cdn.jsdelivr.net/npm/alpinejs@2.8.2/dist/alpine.min.js" defer></script>
    
    <script>
    // Check for URL parameters to show messages
    function checkForMessage() {
        const urlParams = new URLSearchParams(window.location.search);
        const message = urlParams.get('message');
        
        if (message) {
            alert(decodeURIComponent(message).replace(/\+/g, ' '));
            // Remove the message from URL
            const newUrl = window.location.pathname;
            window.history.replaceState({}, document.title, newUrl);
        }
    }
    </script>
    <script>
        // Confirm before deleting product
        function confirmDelete() {
            return confirm('Are you sure you want to delete this product?');
        }
    </script>
</body>
</html>