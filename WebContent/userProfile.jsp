<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.shashi.service.impl.UserServiceImpl"%>
<%@ page import="com.shashi.service.impl.OrderServiceImpl"%>
<%@ page import="com.shashi.beans.UserBean"%>

<%
    String username = (String) session.getAttribute("username");
    String name = "User";
    if (username == null || username.isEmpty()) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    if (username != null && !username.isEmpty()) {
        name = username.split("@")[0]; // Get the part before @ in email
        name = name.substring(0, 1).toUpperCase() + name.substring(1); // Capitalize first letter
    }
    
    // Get user details
    UserServiceImpl userService = new UserServiceImpl();
    UserBean user = userService.getUserDetailsByEmail(username); // Get user details by email without password
    
    // Get order count
    int orderCount = 0;
    if (username != null) {
        orderCount = new OrderServiceImpl().countOrdersByUser(username);
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - ShopEasy</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <style>
        .profile-card {
            transition: all 0.3s ease;
        }
        .profile-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }
    </style>
</head>
<body class="bg-gray-50">
    <jsp:include page="header.jsp" />
    
    <main class="container mx-auto px-4 py-8">
        <!-- Profile Header -->
        <div class="bg-gradient-to-r from-blue-600 to-purple-600 text-white rounded-2xl p-8 mb-8 shadow-lg">
            <div class="flex flex-col md:flex-row justify-between items-start md:items-center">
                <div class="mb-6 md:mb-0">
                    <h1 class="text-3xl md:text-4xl font-bold mb-2">Welcome, <span class="text-yellow-300"><%= name %></span>!</h1>
                    <p class="text-blue-100 text-lg">Manage your profile and preferences</p>
                </div>
                <div class="bg-white bg-opacity-20 backdrop-filter backdrop-blur-sm rounded-xl p-4 w-full md:w-auto">
                    <div class="flex items-center space-x-4">
                        <div class="text-center px-4 py-2">
                            <div class="text-2xl font-bold"><%= orderCount %></div>
                            <div class="text-sm text-blue-100">Orders</div>
                        </div>
                        <div class="h-12 w-px bg-white bg-opacity-30"></div>
                        <div class="text-center px-4 py-2">
                            <div class="text-2xl font-bold">24/7</div>
                            <div class="text-sm text-blue-100">Support</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Profile Content -->
        <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
            <!-- Left Column - Profile Info -->
            <div class="md:col-span-1">
                <div class="bg-white rounded-xl shadow-md overflow-hidden mb-6">
                    <div class="bg-blue-600 px-6 py-4 text-white">
                        <h2 class="text-xl font-semibold">Personal Information</h2>
                    </div>
                    <div class="p-6">
                        <div class="flex flex-col items-center mb-6">
                            <div class="w-24 h-24 bg-blue-100 rounded-full flex items-center justify-center mb-4">
                                <i class="fas fa-user text-4xl text-blue-600"></i>
                            </div>
                            <h3 class="text-lg font-semibold text-gray-800"><%= user.getName() %></h3>
                            <p class="text-gray-500 text-sm"><%= user.getEmail() %></p>
                        </div>
                        
                        <div class="space-y-4">
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-1">Email</label>
                                <p class="bg-gray-50 px-4 py-2 rounded-md text-gray-800"><%= user.getEmail() %></p>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-1">Phone</label>
                                <p class="bg-gray-50 px-4 py-2 rounded-md text-gray-800"><%= user.getMobile() != null ? user.getMobile() : "Not provided" %></p>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-1">Member Since</label>
                                <p class="bg-gray-50 px-4 py-2 rounded-md text-gray-800">January 2023</p>
                            </div>
                        </div>
                        
                        <div class="mt-6">
                            <a href="editProfile.jsp" class="block w-full bg-blue-600 hover:bg-blue-700 text-white text-center font-medium py-2 px-4 rounded-md transition-colors">
                                <i class="fas fa-edit mr-2"></i> Edit Profile
                            </a>
                        </div>
                    </div>
                </div>
                
                <div class="bg-white rounded-xl shadow-md overflow-hidden">
                    <div class="bg-purple-600 px-6 py-4 text-white">
                        <h2 class="text-xl font-semibold">Account Security</h2>
                    </div>
                    <div class="p-6">
                        <div class="space-y-4">
                            <div class="flex items-center justify-between">
                                <div>
                                    <h3 class="font-medium text-gray-800">Password</h3>
                                    <p class="text-sm text-gray-500">Last changed 30 days ago</p>
                                </div>
                                <a href="changePassword.jsp" class="text-blue-600 hover:text-blue-800">Change</a>
                            </div>
                            <div class="flex items-center justify-between">
                                <div>
                                    <h3 class="font-medium text-gray-800">Two-Factor Authentication</h3>
                                    <p class="text-sm text-gray-500">Not enabled</p>
                                </div>
                                <a href="#" class="text-blue-600 hover:text-blue-800">Enable</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Right Column - Orders & Settings -->
            <div class="md:col-span-2">
                <!-- Recent Orders -->
                <div class="bg-white rounded-xl shadow-md overflow-hidden mb-6">
                    <div class="bg-green-600 px-6 py-4 text-white flex justify-between items-center">
                        <h2 class="text-xl font-semibold">Recent Orders</h2>
                        <a href="orderHistory.jsp" class="text-sm text-white hover:text-green-200">View All</a>
                    </div>
                    <div class="p-6">
                        <div class="overflow-x-auto">
                            <table class="min-w-full divide-y divide-gray-200">
                                <thead>
                                    <tr>
                                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Order ID</th>
                                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Date</th>
                                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Amount</th>
                                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
                                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Action</th>
                                    </tr>
                                </thead>
                                <tbody class="bg-white divide-y divide-gray-200">
                                    <!-- Sample order data - replace with actual data from database -->
                                    <tr>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">#ORD12345</td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">May 20, 2023</td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">₹12,999.00</td>
                                        <td class="px-6 py-4 whitespace-nowrap">
                                            <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-green-100 text-green-800">
                                                Delivered
                                            </span>
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-blue-600 hover:text-blue-900">
                                            <a href="orderDetails.jsp?orderId=12345">View Details</a>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">#ORD12346</td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">May 15, 2023</td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">₹40,990.00</td>
                                        <td class="px-6 py-4 whitespace-nowrap">
                                            <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-yellow-100 text-yellow-800">
                                                Shipped
                                            </span>
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-blue-600 hover:text-blue-900">
                                            <a href="orderDetails.jsp?orderId=12346">View Details</a>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
                
                <!-- Preferences -->
                <div class="bg-white rounded-xl shadow-md overflow-hidden">
                    <div class="bg-indigo-600 px-6 py-4 text-white">
                        <h2 class="text-xl font-semibold">Preferences</h2>
                    </div>
                    <div class="p-6">
                        <form action="updatePreferences" method="post" class="space-y-6">
                            <div>
                                <h3 class="font-medium text-gray-800 mb-3">Communication Preferences</h3>
                                <div class="space-y-2">
                                    <div class="flex items-center">
                                        <input id="emailOffers" name="emailOffers" type="checkbox" checked 
                                               class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded">
                                        <label for="emailOffers" class="ml-2 block text-sm text-gray-700">
                                            Email me about special offers and discounts
                                        </label>
                                    </div>
                                    <div class="flex items-center">
                                        <input id="smsNotifications" name="smsNotifications" type="checkbox" 
                                               class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded">
                                        <label for="smsNotifications" class="ml-2 block text-sm text-gray-700">
                                            Send SMS notifications for order updates
                                        </label>
                                    </div>
                                    <div class="flex items-center">
                                        <input id="newsletter" name="newsletter" type="checkbox" checked 
                                               class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded">
                                        <label for="newsletter" class="ml-2 block text-sm text-gray-700">
                                            Subscribe to our newsletter
                                        </label>
                                    </div>
                                </div>
                            </div>
                            
                            <div>
                                <h3 class="font-medium text-gray-800 mb-3">Shopping Preferences</h3>
                                <div class="space-y-2">
                                    <div class="flex items-center">
                                        <input id="saveCart" name="saveCart" type="checkbox" checked 
                                               class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded">
                                        <label for="saveCart" class="ml-2 block text-sm text-gray-700">
                                            Save items in cart for later
                                        </label>
                                    </div>
                                    <div class="flex items-center">
                                        <input id="recentlyViewed" name="recentlyViewed" type="checkbox" checked 
                                               class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded">
                                        <label for="recentlyViewed" class="ml-2 block text-sm text-gray-700">
                                            Remember recently viewed products
                                        </label>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="pt-2">
                                <button type="submit" class="bg-indigo-600 hover:bg-indigo-700 text-white font-medium py-2 px-6 rounded-md transition-colors">
                                    Save Preferences
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <%@ include file="footer.html"%>
    
    <script src="https://cdn.jsdelivr.net/npm/alpinejs@2.8.2/dist/alpine.min.js" defer></script>
    <script>
        // Add any client-side interactivity here
        document.addEventListener('DOMContentLoaded', function() {
            // Example: Add animation to profile cards on scroll
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = 1;
                        entry.target.style.transform = 'translateY(0)';
                    }
                });
            }, { threshold: 0.1 });

            // Observe all profile cards
            document.querySelectorAll('.profile-card').forEach(card => {
                card.style.opacity = 0;
                card.style.transform = 'translateY(20px)';
                card.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                observer.observe(card);
            });
        });
    </script>
</body>
</html>
