<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.shashi.service.impl.*, com.shashi.service.*,com.shashi.beans.*,java.util.*,javax.servlet.ServletOutputStream,java.io.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Details - ShopEasy</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <style>
        .order-card {
            transition: all 0.3s ease;
        }
        .order-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }
        .status-badge {
            display: inline-block;
            padding: 0.25rem 0.75rem;
            border-radius: 9999px;
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: uppercase;
        }
        .status-placed {
            background-color: #FEF3C7;
            color: #92400E;
        }
        .status-shipped {
            background-color: #D1FAE5;
            color: #065F46;
        }
    </style>
</head>
<body class="bg-gray-50">

<%
    /* Checking the user credentials */
    String userName = (String) session.getAttribute("username");
    
    if (userName == null) {
        response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
        return;
    }

    OrderService dao = new OrderServiceImpl();
    List<OrderDetails> orders = dao.getAllOrderDetails(userName);
%>

<jsp:include page="header.jsp" />

<main class="container mx-auto px-4 py-8">
    <!-- Page Header -->
    <div class="bg-gradient-to-r from-blue-600 to-purple-600 text-white rounded-2xl p-8 mb-8 shadow-lg">
        <div class="flex flex-col md:flex-row justify-between items-start md:items-center">
            <div class="mb-6 md:mb-0">
                <h1 class="text-3xl md:text-4xl font-bold mb-2">Your Orders</h1>
                <p class="text-blue-100 text-lg">Track and manage your purchases</p>
            </div>
            <div class="bg-white bg-opacity-20 backdrop-filter backdrop-blur-sm rounded-xl p-4 w-full md:w-auto">
                <div class="flex items-center space-x-4">
                    <div class="text-center px-4 py-2">
                        <div class="text-2xl font-bold"><%= orders.size() %></div>
                        <div class="text-sm text-blue-100">Total Orders</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Orders List -->
    <div class="bg-white rounded-xl shadow-md overflow-hidden mb-8">
        <div class="px-6 py-4 bg-gray-50 border-b border-gray-200">
            <h2 class="text-xl font-semibold text-gray-800">Order History</h2>
        </div>
        
        <% if (orders != null && !orders.isEmpty()) { %>
        <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-gray-200">
                <thead class="bg-gray-50">
                    <tr>
                        <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Product</th>
                        <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Order ID</th>
                        <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Quantity</th>
                        <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Price</th>
                        <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Date</th>
                        <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
                    </tr>
                </thead>
                <tbody class="bg-white divide-y divide-gray-200">
                    <% for (OrderDetails order : orders) { %>
                    <tr class="hover:bg-gray-50 transition-colors">
                        <td class="px-6 py-4 whitespace-nowrap">
                            <div class="flex items-center">
                                <div class="flex-shrink-0 h-12 w-12 rounded-md overflow-hidden">
                                    <img src="./ShowImage?pid=<%= order.getProductId() %>" alt="<%= order.getProdName() %>" class="h-full w-full object-cover">
                                </div>
                                <div class="ml-4">
                                    <div class="text-sm font-medium text-gray-900"><%= order.getProdName() %></div>
                                </div>
                            </div>
                        </td>
                        <td class="px-6 py-4 whitespace-nowrap">
                            <div class="text-sm text-gray-900">#<%= order.getOrderId() %></div>
                        </td>
                        <td class="px-6 py-4 whitespace-nowrap">
                            <div class="text-sm text-gray-900"><%= order.getQty() %></div>
                        </td>
                        <td class="px-6 py-4 whitespace-nowrap">
                            <div class="text-sm font-medium text-gray-900">₹<%= order.getAmount() %></div>
                        </td>
                        <td class="px-6 py-4 whitespace-nowrap">
                            <div class="text-sm text-gray-500"><%= order.getTime() %></div>
                        </td>
                        <td class="px-6 py-4 whitespace-nowrap">
                            <% if (order.getShipped() == 0) { %>
                                <span class="status-badge status-placed">Order Placed</span>
                            <% } else { %>
                                <span class="status-badge status-shipped">Shipped</span>
                            <% } %>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        <% } else { %>
        <div class="py-12 text-center">
            <div class="inline-block p-4 rounded-full bg-blue-100 text-blue-500 mb-4">
                <i class="fas fa-shopping-bag text-4xl"></i>
            </div>
            <h3 class="text-lg font-medium text-gray-900 mb-2">No orders yet</h3>
            <p class="text-gray-500 mb-6">Looks like you haven't placed any orders yet.</p>
            <a href="userHome.jsp" class="inline-flex items-center px-4 py-2 border border-transparent rounded-md shadow-sm text-sm font-medium text-white bg-blue-600 hover:bg-blue-700">
                Start Shopping
            </a>
        </div>
        <% } %>
    </div>
    
    <!-- Quick Actions -->
    <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
        <a href="userHome.jsp" class="order-card bg-white rounded-xl p-6 shadow-md hover:shadow-lg transition-all border-l-4 border-blue-500">
            <div class="flex items-center">
                <div class="bg-blue-100 p-3 rounded-full mr-4">
                    <i class="fas fa-home text-xl text-blue-600"></i>
                </div>
                <div>
                    <h3 class="font-semibold text-gray-800">Continue Shopping</h3>
                    <p class="text-sm text-gray-500">Browse more products</p>
                </div>
            </div>
        </a>
        
        <a href="cartDetails.jsp" class="order-card bg-white rounded-xl p-6 shadow-md hover:shadow-lg transition-all border-l-4 border-green-500">
            <div class="flex items-center">
                <div class="bg-green-100 p-3 rounded-full mr-4">
                    <i class="fas fa-shopping-cart text-xl text-green-600"></i>
                </div>
                <div>
                    <h3 class="font-semibold text-gray-800">View Cart</h3>
                    <p class="text-sm text-gray-500">Check your shopping cart</p>
                </div>
            </div>
        </a>
        
        <a href="userProfile.jsp" class="order-card bg-white rounded-xl p-6 shadow-md hover:shadow-lg transition-all border-l-4 border-purple-500">
            <div class="flex items-center">
                <div class="bg-purple-100 p-3 rounded-full mr-4">
                    <i class="fas fa-user text-xl text-purple-600"></i>
                </div>
                <div>
                    <h3 class="font-semibold text-gray-800">Your Profile</h3>
                    <p class="text-sm text-gray-500">Manage account settings</p>
                </div>
            </div>
        </a>
    </div>
</main>

<%@ include file="footer.html"%>

<script src="https://cdn.jsdelivr.net/npm/alpinejs@2.8.2/dist/alpine.min.js" defer></script>
<script>
    document.addEventListener('DOMContentLoaded', function() {
        // Example: Add animation to order cards on scroll
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.style.opacity = 1;
                    entry.target.style.transform = 'translateY(0)';
                }
            });
        }, { threshold: 0.1 });

        // Observe all order cards
        document.querySelectorAll('.order-card').forEach(card => {
            card.style.opacity = 0;
            card.style.transform = 'translateY(20px)';
            card.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
            observer.observe(card);
        });
    });
</script>
</body>
</html>