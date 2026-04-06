<!-- Footer -->
<footer class="bg-gray-800 text-white pt-12 pb-6" encoding="UTF-8">
    <div class="container mx-auto px-4">
        <div class="flex flex-wrap">
            <!-- About Section -->
            <div class="w-full md:w-1/3 px-4 mb-8">
                <h3 class="text-xl font-semibold mb-4">About ShopEasy</h3>
                <p class="text-gray-300 text-sm leading-relaxed">
                    Your one-stop destination for all your shopping needs. We offer quality products at competitive prices with fast delivery and excellent customer service.
                </p>
            </div>
            
            <!-- Quick Links -->
            <div class="w-full md:w-1/3 px-4 mb-8">
                <h3 class="text-xl font-semibold mb-4">Quick Links</h3>
                <ul class="space-y-2">
                    <li><a href="${pageContext.request.contextPath}/index.jsp" class="text-gray-300 hover:text-white transition-colors">Home</a></li>
                    <li><a href="${pageContext.request.contextPath}/index.jsp?type=mobile" class="text-gray-300 hover:text-white transition-colors">Mobile Phones</a></li>
                    <li><a href="${pageContext.request.contextPath}/index.jsp?type=laptop" class="text-gray-300 hover:text-white transition-colors">Laptops</a></li>
                    <li><a href="${pageContext.request.contextPath}/index.jsp?type=tv" class="text-gray-300 hover:text-white transition-colors">Televisions</a></li>
                    <li><a href="${pageContext.request.contextPath}/#contact" class="text-gray-300 hover:text-white transition-colors">Contact Us</a></li>
                </ul>
            </div>
            
            <!-- Contact Info -->
            <div class="w-full md:w-1/3 px-4 mb-8">
                <h3 class="text-xl font-semibold mb-4">Contact Us</h3>
                <address class="not-italic text-gray-300 text-sm">
                    <div class="flex items-start mb-3">
                        <i class="fas fa-map-marker-alt mt-1 mr-3"></i>
                        <div>123 Shopping Street, City, State 12345</div>
                    </div>
                    <div class="flex items-center mb-3">
                        <i class="fas fa-envelope mr-3"></i>
                        <a href="mailto:info@shopeasy.com" class="hover:text-white transition-colors">info@shopeasy.com</a>
                    </div>
                    <div class="flex items-center mb-3">
                        <i class="fas fa-phone-alt mr-3"></i>
                        <a href="tel:+911234567890" class="hover:text-white transition-colors">+91 12345 67890</a>
                    </div>
                </address>
                <div class="mt-4">
                    <h4 class="font-medium mb-2">Follow Us</h4>
                    <div class="flex space-x-4">
                        <a href="#" class="text-gray-300 hover:text-white transition-colors"><i class="fab fa-facebook-f"></i></a>
                        <a href="#" class="text-gray-300 hover:text-white transition-colors"><i class="fab fa-twitter"></i></a>
                        <a href="#" class="text-gray-300 hover:text-white transition-colors"><i class="fab fa-instagram"></i></a>
                        <a href="#" class="text-gray-300 hover:text-white transition-colors"><i class="fab fa-linkedin-in"></i></a>
                    </div>
                <ul class="space-y-2">
                    <li><a href="#" class="text-gray-400 hover:text-white text-sm">My Account</a></li>
                    <li><a href="#" class="text-gray-400 hover:text-white text-sm">Order Tracking</a></li>
                    <li><a href="#" class="text-gray-400 hover:text-white text-sm">FAQs</a></li>
                    <li><a href="#" class="text-gray-400 hover:text-white text-sm">Return Policy</a></li>
                </ul>
            </div>
            <div>
                <h3 class="text-lg font-semibold mb-4">Contact Us</h3>
                <ul class="space-y-2 text-gray-400 text-sm">
                    <li class="flex items-center">
                        <i class="fas fa-map-marker-alt mr-2"></i>
                        <span>123 Shopping St, City, Country</span>
                    </li>
                    <li class="flex items-center">
                        <i class="fas fa-phone-alt mr-2"></i>
                        <span>+1 234 567 8900</span>
                    </li>
                    <li class="flex items-center">
                        <i class="fas fa-envelope mr-2"></i>
                        <span>support@shoppingcart.com</span>
                    </li>
                </ul>
                <div class="mt-4 flex space-x-4">
                    <a href="#" class="text-gray-400 hover:text-white"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="text-gray-400 hover:text-white"><i class="fab fa-twitter"></i></a>
                    <a href="#" class="text-gray-400 hover:text-white"><i class="fab fa-instagram"></i></a>
                    <a href="#" class="text-gray-400 hover:text-white"><i class="fab fa-linkedin-in"></i></a>
                </div>
            </div>
        </div>
        <div class="border-t border-gray-700 mt-8 pt-6 text-center text-gray-400 text-sm">
            <p>&copy; <%= java.time.Year.now().getValue() %> Shopping Cart. All rights reserved.</p>
        </div>
    </div>
</footer>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- Include necessary JavaScript files -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/js/all.min.js"></script>
<script>
    // Add any global JavaScript here
    document.addEventListener('DOMContentLoaded', function() {
        // Initialize tooltips
        const tooltips = document.querySelectorAll('[title]');
        tooltips.forEach(tooltip => {
            new bootstrap.Tooltip(tooltip);
        });
    });
</script>
