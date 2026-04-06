<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page
	import="com.shashi.service.impl.*, com.shashi.beans.*,com.shashi.service.*,java.util.*"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>ShopEasy - Shipped Orders</title>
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
<body class="font-sans bg-gray-50">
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

	<div class="max-w-7xl mx-auto px-4 py-8 sm:px-6 lg:px-8">
		<h1 class="text-2xl font-bold text-center text-secondary mb-6">
			<i class="fas fa-shipping-fast mr-2"></i>Shipped Orders
		</h1>

		<div class="mt-8 overflow-x-auto">
			<table class="min-w-full divide-y divide-gray-200 shadow-sm rounded-lg overflow-hidden">
				<thead class="bg-primary text-white">
					<tr>
						<th scope="col" class="px-6 py-3 text-left text-xs font-medium uppercase tracking-wider">TransactionId</th>
						<th scope="col" class="px-6 py-3 text-left text-xs font-medium uppercase tracking-wider">ProductId</th>
						<th scope="col" class="px-6 py-3 text-left text-xs font-medium uppercase tracking-wider">Username</th>
						<th scope="col" class="px-6 py-3 text-left text-xs font-medium uppercase tracking-wider">Address</th>
						<th scope="col" class="px-6 py-3 text-left text-xs font-medium uppercase tracking-wider">Quantity</th>
						<th scope="col" class="px-6 py-3 text-left text-xs font-medium uppercase tracking-wider">Amount</th>
						<th scope="col" class="px-6 py-3 text-left text-xs font-medium uppercase tracking-wider">Status</th>
					</tr>
				</thead>
				<tbody class="bg-white divide-y divide-gray-200">

					<%
					OrderServiceImpl orderdao = new OrderServiceImpl();

					List<OrderBean> orders = new ArrayList<OrderBean>();
					orders = orderdao.getAllOrders();
					int count = 0;
					for (OrderBean order : orders) {
						String transId = order.getTransactionId();
						String prodId = order.getProductId();
						int quantity = order.getQuantity();
						int shipped = order.getShipped();
						String userId = new TransServiceImpl().getUserId(transId);
						String userAddr = new UserServiceImpl().getUserAddr(userId);
						if (shipped != 0) {
							count++;
					%>

					<tr class="hover:bg-gray-50">
						<td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500"><%=transId%></td>
						<td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500"><a href="./updateProduct.jsp?prodid=<%=prodId%>" class="text-secondary hover:text-green-700 hover:underline"><%=prodId%></a></td>
						<td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500"><%=userId%></td>
						<td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500"><%=userAddr%></td>
						<td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500"><%=quantity%></td>
						<td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">Rs. <%=order.getAmount()%></td>
						<td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-secondary"><span class="inline-flex items-center px-2.5 py-0.5 rounded-full bg-green-100 text-green-800 font-medium text-xs"><i class="fas fa-check-circle mr-1"></i>SHIPPED</span></td>
					</tr>

					<%
					}
					}
					%>
					<%
					if (count == 0) {
					%>
					<tr>
						<td colspan="7" class="px-6 py-10 text-center text-sm text-gray-500 bg-gray-50">
							<div class="flex flex-col items-center">
								<i class="fas fa-box-open text-4xl text-gray-400 mb-3"></i>
								<p class="text-gray-500 font-medium">No Shipped Items Available</p>
							</div>
						</td>
					</tr>
					<%
					}
					%>
				</tbody>
			</table>
		</div>
	</div>
	<div class="h-24"></div> <!-- Spacer for footer -->

	<%@ include file="footer.html"%>
</body>
</html>