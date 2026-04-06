<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.shashi.service.ProductService"%>
<%@ page import="com.shashi.service.CartService"%>
<%@ page import="com.shashi.beans.ProductBean"%>
<%@ page import="com.shashi.service.impl.ProductServiceImpl"%>
<%@ page import="com.shashi.service.impl.CartServiceImpl"%>
<%@ page import="java.util.*"%>
<%@ page import="javax.servlet.*"%>
<%@ page import="java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<base href="${pageContext.request.contextPath}/" />
<title>ShopEasy</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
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
<!-- jQuery -->
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
</head>
<body class="font-sans">

	<%
	/* Checking the user credentials */
	String userName = (String) session.getAttribute("username");
	String password = (String) session.getAttribute("password");
	String userType = (String) session.getAttribute("usertype");

	boolean isValidUser = true;

	if (userType == null || userName == null || password == null || !userType.equals("customer")) {
		isValidUser = false;
	}

	ProductServiceImpl prodDao = new ProductServiceImpl();
	List<ProductBean> products = new ArrayList<ProductBean>();
	
	// For displaying featured products from each category
	List<ProductBean> featuredMobiles = new ArrayList<ProductBean>();
	List<ProductBean> featuredLaptops = new ArrayList<ProductBean>();
	List<ProductBean> featuredTVs = new ArrayList<ProductBean>();
	List<ProductBean> featuredCameras = new ArrayList<ProductBean>();
	List<ProductBean> featuredSpeakers = new ArrayList<ProductBean>();
	List<ProductBean> featuredTablets = new ArrayList<ProductBean>();
	
	String search = request.getParameter("search");
	String type = request.getParameter("type");
	String message = "All Products";
	
	if (search != null) {
		// Search query
		products = prodDao.searchAllProducts(search);
		message = "Showing Results for '" + search + "'";
	} else if (type != null) {
		// Category filter
		products = prodDao.getAllProductsByType(type);
		message = "Showing Results for '" + type + "'";
	} else {
		// Get all products for the main display
		products = prodDao.getAllProducts();
		
		// Get featured products from each category for the home page
		featuredMobiles = prodDao.getAllProductsByType("mobile");
		featuredLaptops = prodDao.getAllProductsByType("laptop");
		featuredTVs = prodDao.getAllProductsByType("tv");
		featuredCameras = prodDao.getAllProductsByType("camera");
		featuredSpeakers = prodDao.getAllProductsByType("speaker");
		featuredTablets = prodDao.getAllProductsByType("tablet");
	}
	
	if (products.isEmpty()) {
		message = "No items found for the search '" + (search != null ? search : type) + "'";
		products = prodDao.getAllProducts();
	}
	%>

	<jsp:include page="header.jsp" />

	<!-- Category navigation tabs -->
	<div class="container mx-auto px-4 mt-32">
		<div class="flex justify-center mb-12">
			<div class="flex flex-wrap justify-center gap-2">
				<a href="index.jsp" class="px-4 py-2 text-sm font-medium uppercase tracking-wider text-gray-700 hover:text-secondary border-b-2 <%= type == null && search == null ? "border-secondary" : "border-transparent" %> hover:border-secondary transition-colors duration-300">All Products</a>
				<a href="index.jsp?type=mobile" class="px-4 py-2 text-sm font-medium uppercase tracking-wider text-gray-700 hover:text-secondary border-b-2 <%= "mobile".equals(type) ? "border-secondary" : "border-transparent" %> hover:border-secondary transition-colors duration-300">Mobiles</a>
				<a href="index.jsp?type=laptop" class="px-4 py-2 text-sm font-medium uppercase tracking-wider text-gray-700 hover:text-secondary border-b-2 <%= "laptop".equals(type) ? "border-secondary" : "border-transparent" %> hover:border-secondary transition-colors duration-300">Laptops</a>
				<a href="index.jsp?type=tv" class="px-4 py-2 text-sm font-medium uppercase tracking-wider text-gray-700 hover:text-secondary border-b-2 <%= "tv".equals(type) ? "border-secondary" : "border-transparent" %> hover:border-secondary transition-colors duration-300">TVs</a>
				<a href="index.jsp?type=camera" class="px-4 py-2 text-sm font-medium uppercase tracking-wider text-gray-700 hover:text-secondary border-b-2 <%= "camera".equals(type) ? "border-secondary" : "border-transparent" %> hover:border-secondary transition-colors duration-300">Cameras</a>
				<a href="index.jsp?type=speaker" class="px-4 py-2 text-sm font-medium uppercase tracking-wider text-gray-700 hover:text-secondary border-b-2 <%= "speaker".equals(type) ? "border-secondary" : "border-transparent" %> hover:border-secondary transition-colors duration-300">Speakers</a>
				<a href="index.jsp?type=tablet" class="px-4 py-2 text-sm font-medium uppercase tracking-wider text-gray-700 hover:text-secondary border-b-2 <%= "tablet".equals(type) ? "border-secondary" : "border-transparent" %> hover:border-secondary transition-colors duration-300">Tablets</a>
			</div>
		</div>

	<div class="container mx-auto px-4 pb-16">
		<h2 class="text-4xl font-bold text-center mb-4 tracking-tight"><%=message%></h2>
		<div class="text-center mb-12" id="message"></div>
		
		<!-- Start of Product Items List -->
		<%
		// If we're on the home page with no specific filter, show featured products by category
		if (search == null && type == null) {
			// Categories to display featured products from
			String[] categories = {"mobile", "laptop", "tv", "camera", "speaker", "tablet"};
			String[] categoryNames = {"Featured Mobiles", "Featured Laptops", "Featured TVs", "Featured Cameras", "Featured Speakers", "Featured Tablets"};
			
			for (int i = 0; i < categories.length; i++) {
				List<ProductBean> categoryProducts;
				switch(categories[i]) {
					case "mobile": categoryProducts = featuredMobiles; break;
					case "laptop": categoryProducts = featuredLaptops; break;
					case "tv": categoryProducts = featuredTVs; break;
					case "camera": categoryProducts = featuredCameras; break;
					case "speaker": categoryProducts = featuredSpeakers; break;
					case "tablet": categoryProducts = featuredTablets; break;
					default: categoryProducts = new ArrayList<ProductBean>();
				}
				
				// Skip categories with no products
				if (categoryProducts.isEmpty()) continue;
				
				// Show up to 3 products per category
				int productsToShow = Math.min(categoryProducts.size(), 3);
				
				// Only show the category if it has products
				if (productsToShow > 0) {
		%>
			<div class="mb-16">
				<div class="flex justify-between items-center mb-6">
					<h3 class="text-2xl font-bold text-gray-800"><%=categoryNames[i]%></h3>
					<a href="index.jsp?type=<%=categories[i]%>" class="text-secondary hover:text-green-700 font-medium flex items-center transition-colors duration-200">
						View All <i class="fas fa-arrow-right ml-2"></i>
					</a>
				</div>
				<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
				<%
					// Show only the first few products from each category
					for (int j = 0; j < productsToShow; j++) {
						ProductBean product = categoryProducts.get(j);
						int cartQty = new CartServiceImpl().getCartItemCount(userName, product.getProdId());
				%>
					<div class="group">
						<div class="border border-gray-200 overflow-hidden transition-all duration-300 hover:shadow-lg hover:-translate-y-1 flex flex-col h-full">
							<div class="relative overflow-hidden">
								<a href="${pageContext.request.contextPath}/ProductDetailSrv?pid=<%=product.getProdId()%>" class="block">
									<img src="${pageContext.request.contextPath}/ShowImage?pid=<%=product.getProdId()%>" alt="<%=product.getProdName()%>" class="w-full h-64 object-cover transition-transform duration-500 group-hover:scale-105">
								</a>
								<div class="absolute top-0 right-0 bg-secondary text-white text-xs px-2 py-1 m-2 rounded-sm uppercase font-medium"><%=categories[i]%></div>
							</div>
							<div class="p-6 flex flex-col flex-grow">
								<a href="${pageContext.request.contextPath}/ProductDetailSrv?pid=<%=product.getProdId()%>" class="hover:text-secondary transition-colors duration-200">
									<h3 class="text-xl font-semibold mb-2 text-gray-800 tracking-tight"><%=product.getProdName()%></h3>
								</a>
								<%
								String description = product.getProdInfo();
								description = description.substring(0, Math.min(description.length(), 100));
								%>
								<p class="text-gray-600 text-sm mb-4 flex-grow">
									<a href="ProductDetailSrv?pid=<%=product.getProdId()%>" class="hover:text-secondary transition-colors duration-200">
										<%=product.getProdInfo().substring(0, Math.min(product.getProdInfo().length(), 100))%>...
									</a>
								</p>
								<div class="text-2xl font-bold mb-4 text-black">Rs <%=product.getProdPrice()%></div>
								<form method="post" class="flex flex-wrap gap-2">
								<%
								if (!isValidUser) {
								%>
								<a href="login.jsp" class="bg-secondary hover:bg-green-700 text-white py-2 px-4 rounded-sm text-sm uppercase font-medium tracking-wide transition-colors duration-300 text-center w-full">
									<i class="fas fa-sign-in-alt mr-2"></i> Login to Shop
								</a>
								<%
								} else if (cartQty == 0) {
								%>
								<button type="submit"
									formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=1"
									class="bg-secondary hover:bg-green-700 text-white py-2 px-4 rounded-sm text-sm uppercase font-medium tracking-wide transition-colors duration-300 flex-1">
									<i class="fas fa-cart-plus mr-2"></i> Add to Cart
								</button>
								<button type="submit"
									formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=1"
									class="bg-primary hover:bg-gray-800 text-white py-2 px-4 rounded-sm text-sm uppercase font-medium tracking-wide transition-colors duration-300 flex-1">
									<i class="fas fa-bolt mr-2"></i> Buy Now
								</button>
								<%
								} else {
								%>
								<button type="submit"
									formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=0"
									class="bg-red-500 hover:bg-red-600 text-white py-2 px-4 rounded-sm text-sm uppercase font-medium tracking-wide transition-colors duration-300 flex-1">
									<i class="fas fa-trash-alt mr-2"></i> Remove From Cart
								</button>
								<button type="submit" formaction="cartDetails.jsp"
									class="bg-secondary hover:bg-green-700 text-white py-2 px-4 rounded-sm text-sm uppercase font-medium tracking-wide transition-colors duration-300 flex-1">
									<i class="fas fa-check mr-2"></i> Checkout
								</button>
								<%
								}
								%>
							</form>
							</div>
						</div>
					</div>
				<%
					}
				%>
				</div>
			</div>
		<%
				}
			}
		} else {
		// If we're filtering by category or search, show the standard grid
		%>
		<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">

			<%
			for (ProductBean product : products) {
				int cartQty = isValidUser ? new CartServiceImpl().getCartItemCount(userName, product.getPid()) : 0;
				String productName = product.getPname();
				String productType = product.getPtype();
				BigDecimal productPrice = product.getPprice();
				int productQuantity = product.getPquantity();
				String productInfo = product.getPinfo();
				InputStream productImage = product.getPimage();
			%>
			<div class="group">
				<div class="border border-gray-200 overflow-hidden transition-all duration-300 hover:shadow-lg hover:-translate-y-1 flex flex-col h-full">
					<div class="relative overflow-hidden">
						<a href="ProductDetailSrv?pid=<%=product.getProdId()%>" class="block">
							<img src="./ShowImage?pid=<%=product.getProdId()%>" alt="<%=product.getProdName()%>" class="w-full h-64 object-cover transition-transform duration-500 group-hover:scale-105">
						</a>
						<div class="absolute top-0 right-0 bg-secondary text-white text-xs px-2 py-1 m-2 rounded-sm uppercase font-medium"><%=product.getProdType()%></div>
					</div>
					<div class="p-6 flex flex-col flex-grow">
						<a href="ProductDetailSrv?pid=<%=product.getProdId()%>" class="hover:text-secondary transition-colors duration-200">
							<h3 class="text-xl font-semibold mb-2 text-gray-800 tracking-tight"><%=product.getProdName()%></h3>
						</a>
						<%
						String description = product.getProdInfo();
						description = description.substring(0, Math.min(description.length(), 100));
						%>
						<p class="text-gray-600 text-sm mb-4 flex-grow"><%=description%>...</p>
						<div class="text-2xl font-bold mb-4 text-black">Rs <%=product.getProdPrice()%></div>
						<form method="post" class="flex flex-wrap gap-2">
						<%
						if (!isValidUser) {
						%>
						<a href="login.jsp" class="bg-secondary hover:bg-green-700 text-white py-2 px-4 rounded-sm text-sm uppercase font-medium tracking-wide transition-colors duration-300 text-center w-full">
							<i class="fas fa-sign-in-alt mr-2"></i> Login to Shop
						</a>
						<%
						} else if (cartQty == 0) {
						%>
						<button type="submit"
							formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=1"
							class="bg-secondary hover:bg-green-700 text-white py-2 px-4 rounded-sm text-sm uppercase font-medium tracking-wide transition-colors duration-300 flex-1">
							<i class="fas fa-cart-plus mr-2"></i> Add to Cart
						</button>
						<button type="submit"
							formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=1"
							class="bg-primary hover:bg-gray-800 text-white py-2 px-4 rounded-sm text-sm uppercase font-medium tracking-wide transition-colors duration-300 flex-1">
							<i class="fas fa-bolt mr-2"></i> Buy Now
						</button>
						<%
						} else {
						%>
						<button type="submit"
							formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=0"
							class="bg-red-500 hover:bg-red-600 text-white py-2 px-4 rounded-sm text-sm uppercase font-medium tracking-wide transition-colors duration-300 flex-1">
							<i class="fas fa-trash-alt mr-2"></i> Remove From Cart
						</button>
						<button type="submit" formaction="cartDetails.jsp"
							class="bg-secondary hover:bg-green-700 text-white py-2 px-4 rounded-sm text-sm uppercase font-medium tracking-wide transition-colors duration-300 flex-1">
							<i class="fas fa-check mr-2"></i> Checkout
						</button>
						<%
						}
						%>
					</form>
					</div>
				</div>
			</div>

			<%
			}
			%>

		</div>
		<%
		} // End of the else statement for search/type filter
		%>
	</div>
	<!-- End of Product Items List -->

	<%@ include file="footer.jsp"%>

</body>
</html>