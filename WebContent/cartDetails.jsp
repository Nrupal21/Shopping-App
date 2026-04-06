<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page
	import="com.shashi.service.impl.*, com.shashi.service.*,com.shashi.beans.*,java.util.*,javax.servlet.ServletOutputStream,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<title>Shopping Cart - ShopEasy</title>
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
</head>
<body class="font-sans bg-gray-50">

	<%
	/* Checking the user credentials */
	String userName = (String) session.getAttribute("username");
	String password = (String) session.getAttribute("password");

	if (userName == null || password == null) {

		response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");

	}

	String addS = request.getParameter("add");
	if (addS != null) {

		int add = Integer.parseInt(addS);
		String uid = request.getParameter("uid");
		String pid = request.getParameter("pid");
		int avail = Integer.parseInt(request.getParameter("avail"));
		int cartQty = Integer.parseInt(request.getParameter("qty"));
		CartServiceImpl cart = new CartServiceImpl();

		if (add == 1) {
			//Add Product into the cart
			cartQty += 1;
			if (cartQty <= avail) {
				cart.addProductToCart(uid, pid, 1);
			} else {
				response.sendRedirect("./AddtoCart?pid=" + pid + "&pqty=" + cartQty);
			}
		} else if (add == 0) {
			//Remove Product from the cart
			cart.removeProductFromCart(uid, pid);
		}
	}
	%>

	<jsp:include page="header.jsp" />

	<div class="max-w-7xl mx-auto px-4 py-8 sm:px-6 lg:px-8">
		<h1 class="text-2xl font-bold text-center text-secondary mb-6">
			<i class="fas fa-shopping-cart mr-2"></i>Your Shopping Cart
		</h1>
		
		<!-- Start of Product Items List -->
		<div class="mt-8 overflow-x-auto">
			<table class="min-w-full divide-y divide-gray-200 shadow-sm rounded-lg overflow-hidden">
				<thead class="bg-primary text-white">
					<tr>
						<th scope="col" class="px-4 py-3 text-left text-xs font-medium uppercase tracking-wider">Product</th>
						<th scope="col" class="px-4 py-3 text-left text-xs font-medium uppercase tracking-wider">Details</th>
						<th scope="col" class="px-4 py-3 text-left text-xs font-medium uppercase tracking-wider">Price</th>
						<th scope="col" class="px-4 py-3 text-left text-xs font-medium uppercase tracking-wider">Quantity</th>
						<th scope="col" class="px-4 py-3 text-center text-xs font-medium uppercase tracking-wider">Actions</th>
						<th scope="col" class="px-4 py-3 text-right text-xs font-medium uppercase tracking-wider">Subtotal</th>
					</tr>
				</thead>
				<tbody class="bg-white divide-y divide-gray-200">

				<%
				CartServiceImpl cart = new CartServiceImpl();
				List<CartBean> cartItems = new ArrayList<CartBean>();
				cartItems = cart.getAllCartItems(userName);
				double totAmount = 0;
				for (CartBean item : cartItems) {

					String prodId = item.getProdId();

					int prodQuantity = item.getQuantity();

					ProductBean product = new ProductServiceImpl().getProductDetails(prodId);

					double currAmount = product.getProdPrice() * prodQuantity;

					totAmount += currAmount;

					if (prodQuantity > 0) {
				%>

				<tr class="hover:bg-gray-50">
					<td class="px-4 py-4 whitespace-nowrap">
						<div class="flex-shrink-0 h-16 w-16">
							<img class="h-16 w-16 rounded-md object-cover" src="./ShowImage?pid=<%=product.getProdId()%>" alt="<%=product.getProdName()%>">
						</div>
					</td>
					<td class="px-4 py-4">
						<div class="text-sm font-medium text-gray-900"><%=product.getProdName()%></div>
						<div class="text-sm text-gray-500"><%=product.getProdType()%></div>
					</td>
					<td class="px-4 py-4 whitespace-nowrap">
						<div class="text-sm font-medium text-gray-900">Rs.<%=product.getProdPrice()%></div>
					</td>
					<td class="px-4 py-4 whitespace-nowrap">
						<form method="post" action="./UpdateToCart" class="flex items-center space-x-2">
							<input type="number" name="pqty" value="<%=prodQuantity%>" min="0"
								class="w-16 px-2 py-1 border border-gray-300 rounded-md focus:outline-none focus:ring-1 focus:ring-secondary focus:border-secondary">
							<input type="hidden" name="pid" value="<%=product.getProdId()%>">
							<button type="submit" class="inline-flex items-center px-2.5 py-1.5 border border-transparent text-xs font-medium rounded text-white bg-secondary hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-secondary transition-colors duration-200">
								<i class="fas fa-sync-alt mr-1"></i> Update
							</button>
						</form>
					</td>
					<td class="px-4 py-4 whitespace-nowrap text-center">
						<div class="flex justify-center space-x-3">
							<a href="cartDetails.jsp?add=1&uid=<%=userName%>&pid=<%=product.getProdId()%>&avail=<%=product.getProdQuantity()%>&qty=<%=prodQuantity%>"
								class="text-secondary hover:text-green-700 transition-colors duration-200">
								<i class="fas fa-plus-circle text-lg"></i>
							</a>
							<a href="cartDetails.jsp?add=0&uid=<%=userName%>&pid=<%=product.getProdId()%>&avail=<%=product.getProdQuantity()%>&qty=<%=prodQuantity%>"
								class="text-red-500 hover:text-red-700 transition-colors duration-200">
								<i class="fas fa-minus-circle text-lg"></i>
							</a>
						</div>
					</td>
					<td class="px-4 py-4 whitespace-nowrap text-right text-sm font-medium">
						<span class="font-semibold">Rs.<%=currAmount%></span>
					</td>
				</tr>

				<%
				}
				}
				%>

				<tr class="bg-gray-50">
					<td colspan="5" class="px-4 py-4 whitespace-nowrap text-right text-sm font-medium text-gray-700">
						Total Amount
					</td>
					<td class="px-4 py-4 whitespace-nowrap text-right text-sm font-bold text-primary">
						Rs.<%=totAmount%>
					</td>
				</tr>
				<%
				if (totAmount != 0) {
				%>
				<tr class="bg-white">
					<td colspan="6" class="px-4 py-4">
						<div class="flex justify-end space-x-4">
							<form method="post">
								<button formaction="userHome.jsp"
									class="px-6 py-2 border border-gray-300 rounded-md text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-secondary transition-colors duration-200">
									<i class="fas fa-arrow-left mr-2"></i> Continue Shopping
								</button>
							</form>
							
							<form method="post">
								<button formaction="payment.jsp?amount=<%=totAmount%>"
									class="px-6 py-2 border border-transparent rounded-md shadow-sm text-sm font-medium text-white bg-secondary hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-secondary transition-colors duration-200">
									<i class="fas fa-credit-card mr-2"></i> Proceed to Checkout
								</button>
							</form>
						</div>
					</td>
				</tr>
				<%
				}
				%>
				</tbody>
			</table>
		</div>
		
		<%
		if (cartItems.isEmpty()) {
		%>
		<div class="py-16 text-center">
			<div class="flex flex-col items-center">
				<i class="fas fa-shopping-cart text-5xl text-gray-300 mb-4"></i>
				<h3 class="text-xl font-medium text-gray-900 mb-1">Your cart is empty</h3>
				<p class="text-gray-500 mb-6">Looks like you haven't added any products to your cart yet.</p>
				<a href="userHome.jsp" class="inline-flex items-center px-4 py-2 border border-transparent shadow-sm text-sm font-medium rounded-md text-white bg-secondary hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-secondary transition-colors duration-200">
					<i class="fas fa-shopping-bag mr-2"></i> Start Shopping
				</a>
			</div>
		</div>
		<%
		}
		%>
	</div>
	<!-- End of Product Items List -->


	<%@ include file="footer.html"%>

</body>
</html>