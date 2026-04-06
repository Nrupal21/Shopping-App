<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.shashi.service.impl.ProductServiceImpl"%>
<%@ page import="com.shashi.service.ProductService"%>
<%@ page import="com.shashi.beans.ProductBean"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.ArrayList"%>
<%
    // Get product type from request parameter
    String type = request.getParameter("type");
    
    // Initialize product service
    ProductService productService = new ProductServiceImpl();
    
    // Get products based on type or get all products
    List<ProductBean> products = new ArrayList<>();
    if (type != null && !type.isEmpty()) {
        products = productService.getAllProductsByType(type);
    } else {
        products = productService.getAllProducts();
    }
    
    // Limit to 8 products for featured section
    int limit = 8;
    int count = 0;
    
    // Check if we have products
    if (products != null && !products.isEmpty()) {
        for (ProductBean product : products) {
            if (count >= limit) break;
            count++;
%>
            <div class="product-card bg-white rounded-xl overflow-hidden shadow-md hover:shadow-xl transition-all">
                <div class="relative">
                    <img src="./ShowImage?pid=<%= product.getProdId() %>" alt="<%= product.getProdName() %>" 
                         class="w-full h-48 object-cover">
                    <% if (product.getProdQuantity() < 5 && product.getProdQuantity() > 0) { %>
                        <div class="absolute top-2 right-2 bg-yellow-500 text-white text-xs px-2 py-1 rounded-md">
                            Only <%= product.getProdQuantity() %> left
                        </div>
                    <% } else if (product.getProdQuantity() <= 0) { %>
                        <div class="absolute top-2 right-2 bg-red-500 text-white text-xs px-2 py-1 rounded-md">
                            Out of Stock
                        </div>
                    <% } %>
                </div>
                <div class="p-4">
                    <div class="flex justify-between items-start mb-2">
                        <h3 class="font-semibold text-gray-800 text-lg"><%= product.getProdName() %></h3>
                        <span class="bg-blue-100 text-blue-800 text-xs px-2 py-1 rounded-md"><%= product.getProdType() %></span>
                    </div>
                    <p class="text-gray-600 text-sm mb-3 line-clamp-2 h-10"><%= product.getProdInfo() %></p>
                    <div class="flex justify-between items-center">
                        <span class="text-lg font-bold text-gray-800">₹<%= product.getProdPrice() %></span>
                        <% if (product.getProdQuantity() > 0) { %>
                            <a href="./AddtoCart?pid=<%= product.getProdId() %>&pqty=1" 
                               class="bg-blue-600 hover:bg-blue-700 text-white px-3 py-1 rounded-md text-sm transition-colors">
                                Add to Cart
                            </a>
                        <% } else { %>
                            <button disabled 
                                    class="bg-gray-300 text-gray-500 px-3 py-1 rounded-md text-sm cursor-not-allowed">
                                Out of Stock
                            </button>
                        <% } %>
                    </div>
                </div>
            </div>
<%
        }
    } else {
%>
        <div class="col-span-full text-center py-8">
            <div class="text-gray-400 mb-2">
                <i class="fas fa-box-open text-5xl"></i>
            </div>
            <h3 class="text-xl font-medium text-gray-700">No products found</h3>
            <p class="text-gray-500">Try a different category or check back later</p>
        </div>
<%
    }
%>
