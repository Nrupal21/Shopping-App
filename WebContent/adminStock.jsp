<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.shashi.service.impl.*, com.shashi.service.*, com.shashi.beans.*, java.util.*, javax.servlet.ServletOutputStream, java.io.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Product Stock Management - ShopEasy Admin</title>
    <meta charset="utf-8">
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
        return;
    } else if (userName == null || password == null) {
        response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
        return;
    }
    %>

    <jsp:include page="header.jsp" />

    <div class="container mx-auto px-4 py-8">
        <!-- Page Header -->
        <div class="flex flex-col md:flex-row justify-between items-start md:items-center mb-8">
            <div>
                <h1 class="text-3xl font-bold text-gray-800">Product Stock Management</h1>
                <p class="text-gray-600 mt-2">View and manage product inventory levels</p>
            </div>
            <a href="adminViewProduct.jsp" class="mt-4 md:mt-0 inline-flex items-center px-4 py-2 bg-purple-600 hover:bg-purple-700 text-white rounded-md transition-colors duration-200">
                <i class="fas fa-arrow-left mr-2"></i> Back to Products
            </a>
        </div>

        <!-- Stock Table -->
        <div class="bg-white rounded-xl shadow-md overflow-hidden">
            <div class="px-6 py-4 border-b border-gray-200">
                <h2 class="text-xl font-semibold text-gray-800">Current Stock Levels</h2>
            </div>
            <div class="overflow-x-auto">
                <table class="min-w-full divide-y divide-gray-200">
                    <thead class="bg-gray-50">
                        <tr>
                            <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Image</th>
                            <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Product ID</th>
                            <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Name</th>
                            <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Type</th>
                            <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Price</th>
                            <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Sold Qty</th>
                            <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Stock Qty</th>
                            <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
                        </tr>
                    </thead>
                    <tbody class="bg-white divide-y divide-gray-200">
                        <%
                        ProductServiceImpl productDao = new ProductServiceImpl();
                        List<ProductBean> products = new ArrayList<ProductBean>();
                        products = productDao.getAllProducts();
                        for (ProductBean product : products) {
                        %>
                        <tr>
                            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                                <img src="./ShowImage?pid=<%=product.getProdId()%>" style="width: 50px; height: 50px;">
                            </td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                                <a href="./updateProduct.jsp?prodid=<%=product.getProdId()%>"><%=product.getProdId()%></a>
                            </td>
                            <%
                            String name = product.getProdName();
                            name = name.substring(0, Math.min(name.length(), 25)) + "..";
                            %>
                            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900"><%=name%></td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900"><%=product.getProdType().toUpperCase()%></td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900"><%=product.getProdPrice()%></td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900"><%=new OrderServiceImpl().countSoldItem(product.getProdId())%></td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900"><%=product.getProdQuantity()%></td>
                            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                                <form method="post">
                                    <button type="submit" formaction="updateProduct.jsp?prodid=<%=product.getProdId()%>" class="inline-flex items-center px-4 py-2 bg-purple-600 hover:bg-purple-700 text-white rounded-md transition-colors duration-200">
                                        <i class="fas fa-edit mr-2"></i> Update
                                    </button>
                                </form>
                                <form method="post">
                                    <button type="submit" formaction="./RemoveProductSrv?prodid=<%=product.getProdId()%>" class="inline-flex items-center px-4 py-2 bg-red-600 hover:bg-red-700 text-white rounded-md transition-colors duration-200">
                                        <i class="fas fa-trash-alt mr-2"></i> Remove
                                    </button>
                                </form>
                            </td>
                        </tr>
                        <%
                        }
                        %>
                        <%
                        if (products.size() == 0) {
                        %>
                        <tr>
                            <td colspan="8" class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900 text-center">No Items Available</td>
                        </tr>
                        <%
                        }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <%@ include file="footer.html"%>
</body>
</html>