<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<%@ page import="com.shashi.service.impl.CartServiceImpl"%>
<%@ page import="com.shashi.service.impl.OrderServiceImpl"%>

<%
    String username = (String) session.getAttribute("username");
    String name = "User";
    if (username != null && !username.isEmpty()) {
        name = username.split("@")[0]; // Get the part before @ in email
        name = name.substring(0, 1).toUpperCase() + name.substring(1); // Capitalize first letter
    }
    
    // Get cart count
    int cartCount = 0;
    if (username != null) {
        cartCount = new CartServiceImpl().getCartCount(username);
    }
    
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
    <title>Welcome to ShopEasy - Your Personal Shopping Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <style>
        .category-card {
            transition: all 0.3s ease;
        }
        .category-card:hover {
            transform: translateY(-5px);
        }
        .quick-action-card {
            transition: all 0.3s ease;
        }
        .quick-action-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }
    </style>
</head>
<body class="bg-gray-50">
    <jsp:include page="header.jsp" />
    
    <main class="container mx-auto px-4 py-8">
        <!-- Welcome Section with User Greeting -->
        <div class="bg-gradient-to-r from-blue-600 to-purple-600 text-white rounded-2xl p-8 mb-8 shadow-lg">
            <div class="flex flex-col md:flex-row justify-between items-start md:items-center">
                <div class="mb-6 md:mb-0">
                    <h1 class="text-3xl md:text-4xl font-bold mb-2">Welcome back, <span class="text-yellow-300"><%= name %></span>!</h1>
                    <p class="text-blue-100 text-lg">Discover amazing products at the best prices</p>
                </div>
                <div class="bg-white bg-opacity-20 backdrop-filter backdrop-blur-sm rounded-xl p-4 w-full md:w-auto">
                    <div class="flex items-center space-x-4">
                        <div class="text-center px-4 py-2">
                            <div class="text-2xl font-bold"><%= cartCount %></div>
                            <div class="text-sm text-blue-100">In Cart</div>
                        </div>
                        <div class="h-12 w-px bg-white bg-opacity-30"></div>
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

        <!-- Quick Actions -->
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-10">
            <a href="cartDetails.jsp" class="quick-action-card bg-white rounded-xl p-6 shadow-md hover:shadow-lg transition-all border-l-4 border-blue-500">
                <div class="flex items-center">
                    <div class="bg-blue-100 p-3 rounded-full mr-4">
                        <i class="fas fa-shopping-cart text-blue-600 text-xl"></i>
                    </div>
                    <div>
                        <h3 class="font-semibold text-gray-800">Your Cart</h3>
                        <p class="text-sm text-gray-500"><%= cartCount %> items</p>
                    </div>
                </div>
            </a>
            <a href="orderDetails.jsp" class="quick-action-card bg-white rounded-xl p-6 shadow-md hover:shadow-lg transition-all border-l-4 border-green-500">
                <div class="flex items-center">
                    <div class="bg-green-100 p-3 rounded-full mr-4">
                        <i class="fas fa-box-open text-green-600 text-xl"></i>
                    </div>
                    <div>
                        <h3 class="font-semibold text-gray-800">Your Orders</h3>
                        <p class="text-sm text-gray-500"><%= orderCount %> orders</p>
                    </div>
                </div>
            </a>
            <a href="userProfile.jsp" class="quick-action-card bg-white rounded-xl p-6 shadow-md hover:shadow-lg transition-all border-l-4 border-purple-500">
                <div class="flex items-center">
                    <div class="bg-purple-100 p-3 rounded-full mr-4">
                        <i class="fas fa-user-cog text-purple-600 text-xl"></i>
                    </div>
                    <div>
                        <h3 class="font-semibold text-gray-800">Account Settings</h3>
                        <p class="text-sm text-gray-500">Manage profile</p>
                    </div>
                </div>
            </a>
        </div>

        <!-- Categories -->
        <section class="mb-12">
            <div class="flex justify-between items-center mb-6">
                <h2 class="text-2xl font-bold text-gray-800">Shop by Category</h2>
                <a href="userHome.jsp" class="text-blue-600 hover:text-blue-800 text-sm font-medium">View All</a>
            </div>
            <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-6 gap-4">
                <a href="userHome.jsp?type=mobile" class="category-card bg-white p-4 rounded-xl shadow-md hover:shadow-xl transition-all text-center">
                    <div class="bg-blue-50 p-4 rounded-lg mb-3 inline-block">
                        <i class="fas fa-mobile-alt text-3xl text-blue-600"></i>
                    </div>
                    <h3 class="font-semibold text-gray-800">Mobiles</h3>
                    <p class="text-xs text-gray-500 mt-1">Latest models</p>
                </a>
                <a href="userHome.jsp?type=laptop" class="category-card bg-white p-4 rounded-xl shadow-md hover:shadow-xl transition-all text-center">
                    <div class="bg-green-50 p-4 rounded-lg mb-3 inline-block">
                        <i class="fas fa-laptop text-3xl text-green-600"></i>
                    </div>
                    <h3 class="font-semibold text-gray-800">Laptops</h3>
                    <p class="text-xs text-gray-500 mt-1">Powerful & portable</p>
                </a>
                <a href="userHome.jsp?type=tv" class="category-card bg-white p-4 rounded-xl shadow-md hover:shadow-xl transition-all text-center">
                    <div class="bg-purple-50 p-4 rounded-lg mb-3 inline-block">
                        <i class="fas fa-tv text-3xl text-purple-600"></i>
                    </div>
                    <h3 class="font-semibold text-gray-800">TVs</h3>
                    <p class="text-xs text-gray-500 mt-1">Crystal clear display</p>
                </a>
                <a href="userHome.jsp?type=camera" class="category-card bg-white p-4 rounded-xl shadow-md hover:shadow-xl transition-all text-center">
                    <div class="bg-yellow-50 p-4 rounded-lg mb-3 inline-block">
                        <i class="fas fa-camera text-3xl text-yellow-600"></i>
                    </div>
                    <h3 class="font-semibold text-gray-800">Cameras</h3>
                    <p class="text-xs text-gray-500 mt-1">Capture memories</p>
                </a>
                <a href="userHome.jsp?type=speaker" class="category-card bg-white p-4 rounded-xl shadow-md hover:shadow-xl transition-all text-center">
                    <div class="bg-red-50 p-4 rounded-lg mb-3 inline-block">
                        <i class="fas fa-volume-up text-3xl text-red-600"></i>
                    </div>
                    <h3 class="font-semibold text-gray-800">Speakers</h3>
                    <p class="text-xs text-gray-500 mt-1">Amazing sound</p>
                </a>
                <a href="userHome.jsp?type=tablet" class="category-card bg-white p-4 rounded-xl shadow-md hover:shadow-xl transition-all text-center">
                    <div class="bg-indigo-50 p-4 rounded-lg mb-3 inline-block">
                        <i class="fas fa-tablet-alt text-3xl text-indigo-600"></i>
                    </div>
                    <h3 class="font-semibold text-gray-800">Tablets</h3>
                    <p class="text-xs text-gray-500 mt-1">Portable power</p>
                </a>
            </div>
        </section>

        <!-- Featured Products -->
        <section id="featured-products" class="mb-12">
            <div class="flex justify-between items-center mb-6">
                <h2 class="text-2xl font-bold text-gray-800">Featured Products</h2>
                <a href="userHome.jsp" class="text-blue-600 hover:text-blue-800 text-sm font-medium">View All</a>
            </div>
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-6">
                <jsp:include page="productList.jsp" />
            </div>
        </section>

        <!-- Special Offers Banner -->
        <div class="bg-gradient-to-r from-yellow-400 to-yellow-500 rounded-2xl p-6 mb-12 text-white relative overflow-hidden">
            <div class="relative z-10 max-w-2xl">
                <h3 class="text-2xl font-bold mb-2">Special Offer!</h3>
                <p class="mb-4">Get 20% off on your first order. Use code: <span class="font-bold">WELCOME20</span></p>
                <a href="userHome.jsp?discount=welcome20" class="bg-white text-yellow-600 px-6 py-2 rounded-lg font-semibold hover:bg-gray-100 transition-colors inline-block">
                    Shop Now
                </a>
            </div>
            <div class="absolute right-0 top-0 h-full w-1/3 bg-cover bg-center opacity-20" style="background-image: url('https://cdn-icons-png.flaticon.com/512/869/869869.png');"></div>
        </div>
    </main>

    <jsp:include page="footer.jsp" />
    
    <script src="https://cdn.jsdelivr.net/npm/alpinejs@2.8.2/dist/alpine.min.js" defer></script>
    <script>
        // Add any client-side interactivity here
        document.addEventListener('DOMContentLoaded', function() {
            // Example: Add animation to product cards on scroll
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = 1;
                        entry.target.style.transform = 'translateY(0)';
                    }
                });
            }, { threshold: 0.1 });

            // Observe all product cards
            document.querySelectorAll('.product-card').forEach(card => {
                card.style.opacity = 0;
                card.style.transform = 'translateY(20px)';
                card.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                observer.observe(card);
            });
        });
    </script>
</body>
</html>
