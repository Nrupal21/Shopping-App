<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.shashi.service.impl.*, com.shashi.service.*, com.shashi.utility.*"%>
<% 
    // Get the current page title or set a default one
    String pageTitle = (String) request.getAttribute("pageTitle");
    if (pageTitle == null) {
        pageTitle = "ShopEasy - Your One-Stop Shop";
    } else {
        pageTitle = "ShopEasy - " + pageTitle;
    }
    
    // Check if user is logged in
    String userName = (String) session.getAttribute("username");
    String userType = (String) session.getAttribute("usertype");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <base href="${pageContext.request.contextPath}/" />
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= pageTitle %></title>
    
    <!-- Favicon -->
    <link rel="icon" href="${pageContext.request.contextPath}/favicon.ico" type="image/x-icon">
    
    <!-- Meta Tags -->
    <meta name="description" content="ShopEasy - Your one-stop destination for all your shopping needs. Quality products at competitive prices.">
    <meta name="keywords" content="ecommerce, online shopping, shop, buy, products">
    <meta name="author" content="ShopEasy">
    
    <!-- Open Graph / Facebook -->
    <meta property="og:type" content="website">
    <meta property="og:url" content="<%= request.getRequestURL() %>">
    <meta property="og:title" content="<%= pageTitle %>">
    <meta property="og:description" content="ShopEasy - Your one-stop destination for all your shopping needs.">
    <meta property="og:image" content="${pageContext.request.contextPath}/images/og-image.jpg">
    
    <!-- Twitter -->
    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:url" content="<%= request.getRequestURL() %>">
    <meta name="twitter:title" content="<%= pageTitle %>">
    <meta name="twitter:description" content="ShopEasy - Your one-stop destination for all your shopping needs.">
    <meta name="twitter:image" content="${pageContext.request.contextPath}/images/og-image.jpg">
    
    <!-- Preconnect to external domains -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link rel="preconnect" href="https://cdnjs.cloudflare.com">
    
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
                    animation: {
                        'fade-in': 'fadeIn 0.3s ease-in-out',
                        'slide-down': 'slideDown 0.3s ease-out',
                    },
                    keyframes: {
                        fadeIn: {
                            '0%': { opacity: '0' },
                            '100%': { opacity: '1' },
                        },
                        slideDown: {
                            '0%': { transform: 'translateY(-10px)', opacity: '0' },
                            '100%': { transform: 'translateY(0)', opacity: '1' },
                        },
                    },
                }
            }
        }
    </script>
    
    <!-- Google Fonts - Inter -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <!-- jQuery -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js" integrity="sha256-/xUj+3OJU5yExlq6GSYGSHk7tPXikynS7ogEvDej/m4=" crossorigin="anonymous"></script>
    
    <!-- Custom CSS -->
    <style>
        /* Custom scrollbar */
        ::-webkit-scrollbar {
            width: 8px;
            height: 8px;
        }
        
        ::-webkit-scrollbar-track {
            background: #f1f1f1;
        }
        
        ::-webkit-scrollbar-thumb {
            background: #888;
            border-radius: 4px;
        }
        
        ::-webkit-scrollbar-thumb:hover {
            background: #555;
        }
        
        /* Animation classes */
        .animate-fade-in {
            animation: fadeIn 0.3s ease-in-out;
        }
        
        .animate-slide-down {
            animation: slideDown 0.3s ease-out;
        }
        
        /* Custom focus styles */
        .focus-outline:focus {
            outline: 2px solid #2E933C;
            outline-offset: 2px;
        }
    </style>
</head>
<body class="font-sans bg-gray-50 min-h-screen flex flex-col">
    <!-- Skip to main content link for accessibility -->
    <a href="#main-content" class="sr-only focus:not-sr-only focus:fixed focus:top-4 focus:left-4 focus:z-50 focus:px-4 focus:py-2 focus:bg-white focus:text-secondary focus:font-bold focus:rounded focus:shadow-lg">
        Skip to main content
    </a>
    
    <!-- Header -->
    <header class="bg-white shadow-md sticky top-0 z-40">
        <!-- Top Bar -->
        <div class="bg-secondary text-white text-sm">
            <div class="container mx-auto px-4">
                <div class="flex justify-between items-center py-2">
                    <div class="flex items-center space-x-4">
                        <span><i class="fas fa-phone-alt mr-1"></i> +91 12345 67890</span>
                        <span><i class="fas fa-envelope mr-1"></i> info@shopeasy.com</span>
                    </div>
                    <div class="flex items-center space-x-4">
                        <a href="#" class="hover:text-accent transition-colors"><i class="fab fa-facebook-f"></i></a>
                        <a href="#" class="hover:text-accent transition-colors"><i class="fab fa-twitter"></i></a>
                        <a href="#" class="hover:text-accent transition-colors"><i class="fab fa-instagram"></i></a>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Main Navigation -->
        <div class="container mx-auto px-4">
            <div class="flex justify-between items-center py-4">
                <!-- Logo -->
                <a href="${pageContext.request.contextPath}/index.jsp" class="text-3xl font-bold text-primary hover:text-secondary transition-colors">
                    Shop<span class="text-secondary">Easy</span>
                </a>
                
                <!-- Search Bar -->
                <div class="hidden md:flex flex-1 max-w-2xl mx-8">
                    <form action="${pageContext.request.contextPath}/index.jsp" method="get" class="w-full flex">
                        <input type="text" name="search" placeholder="Search for products..." 
                               class="w-full px-4 py-2 border border-gray-300 rounded-l-md focus:outline-none focus:ring-2 focus:ring-secondary focus:border-transparent">
                        <button type="submit" class="bg-secondary text-white px-4 rounded-r-md hover:bg-green-700 transition-colors">
                            <i class="fas fa-search"></i>
                        </button>
                    </form>
                </div>
                
                <!-- User Actions -->
                <div class="flex items-center space-x-4">
                    <% if (userName == null) { %>
                        <!-- Not logged in -->
                        <a href="${pageContext.request.contextPath}/login.jsp" 
                           class="text-gray-700 hover:text-secondary transition-colors">
                            <i class="fas fa-user mr-1"></i> Sign In
                        </a>
                        <a href="${pageContext.request.contextPath}/register.jsp" 
                           class="bg-secondary text-white px-4 py-2 rounded-md hover:bg-green-700 transition-colors">
                            Register
                        </a>
                    <% } else { %>
                        <!-- Logged in -->
                        <div class="relative" id="userDropdownContainer">
                            <button id="userDropdownToggle" class="flex items-center space-x-1 text-gray-700 hover:text-secondary focus:outline-none">
                                <i class="fas fa-user-circle text-2xl"></i>
                                <span class="hidden md:inline"><%= userName %></span>
                                <i class="fas fa-chevron-down text-xs ml-1"></i>
                            </button>
                            <div id="userDropdownMenu" class="absolute right-0 mt-2 w-48 bg-white rounded-md shadow-lg py-1 z-50 hidden">
                                <a href="${pageContext.request.contextPath}/userProfile.jsp" class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-100">
                                    <i class="fas fa-user mr-2"></i> Profile
                                </a>
                                <a href="${pageContext.request.contextPath}/orderHistory.jsp" class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-100">
                                    <i class="fas fa-history mr-2"></i> Orders
                                </a>
                                <div class="border-t border-gray-100 my-1"></div>
                                <a href="${pageContext.request.contextPath}/LogoutSrv" class="block px-4 py-2 text-sm text-red-600 hover:bg-gray-100">
                                    <i class="fas fa-sign-out-alt mr-2"></i> Logout
                                </a>
                            </div>
                        </div>
                    <% } %>
                    
                    <!-- Cart -->
                    <a href="${pageContext.request.contextPath}/cartDetails.jsp" class="relative text-gray-700 hover:text-secondary transition-colors">
                        <i class="fas fa-shopping-cart text-2xl"></i>
                        <span class="absolute -top-2 -right-2 bg-secondary text-white text-xs font-bold rounded-full h-5 w-5 flex items-center justify-center">0</span>
                    </a>
                    
                    <!-- Mobile menu button -->
                    <button id="mobile-menu-button" class="md:hidden text-gray-700 hover:text-secondary focus:outline-none">
                        <i class="fas fa-bars text-2xl"></i>
                    </button>
                </div>
            </div>
            
            <!-- Mobile Search -->
            <div class="md:hidden mb-4">
                <form action="${pageContext.request.contextPath}/index.jsp" method="get" class="flex">
                    <input type="text" name="search" placeholder="Search for products..." 
                           class="flex-1 px-4 py-2 border border-gray-300 rounded-l-md focus:outline-none focus:ring-2 focus:ring-secondary focus:border-transparent">
                    <button type="submit" class="bg-secondary text-white px-4 rounded-r-md hover:bg-green-700 transition-colors">
                        <i class="fas fa-search"></i>
                    </button>
                </form>
            </div>
        </div>
        
        <!-- Mobile Menu -->
        <div id="mobile-menu" class="hidden md:hidden bg-white border-t border-gray-200">
            <div class="container mx-auto px-4 py-2">
                <a href="${pageContext.request.contextPath}/index.jsp" class="block py-2 px-4 text-gray-700 hover:bg-gray-100 rounded-md">Home</a>
                <a href="${pageContext.request.contextPath}/index.jsp?type=mobile" class="block py-2 px-4 text-gray-700 hover:bg-gray-100 rounded-md">Mobiles</a>
                <a href="${pageContext.request.contextPath}/index.jsp?type=laptop" class="block py-2 px-4 text-gray-700 hover:bg-gray-100 rounded-md">Laptops</a>
                <a href="${pageContext.request.contextPath}/index.jsp?type=tv" class="block py-2 px-4 text-gray-700 hover:bg-gray-100 rounded-md">TVs</a>
                <a href="${pageContext.request.contextPath}/index.jsp?type=camera" class="block py-2 px-4 text-gray-700 hover:bg-gray-100 rounded-md">Cameras</a>
                <% if (userName != null) { %>
                    <div class="border-t border-gray-200 my-2"></div>
                    <a href="${pageContext.request.contextPath}/userProfile.jsp" class="block py-2 px-4 text-gray-700 hover:bg-gray-100 rounded-md">My Profile</a>
                    <a href="${pageContext.request.contextPath}/orderHistory.jsp" class="block py-2 px-4 text-gray-700 hover:bg-gray-100 rounded-md">My Orders</a>
                    <a href="${pageContext.request.contextPath}/LogoutSrv" class="block py-2 px-4 text-red-600 hover:bg-gray-100 rounded-md">Logout</a>
                <% } %>
            </div>
        </div>
    </header>
    
    <!-- Main Content -->
    <main id="main-content" class="flex-grow">