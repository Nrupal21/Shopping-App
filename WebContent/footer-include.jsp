<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

    </main>
    <!-- End of Main Content -->
    
    <!-- Back to Top Button -->
    <button onclick="topFunction()" id="backToTop" class="hidden fixed bottom-6 right-6 bg-secondary text-white p-3 rounded-full shadow-lg hover:bg-green-700 transition-colors duration-300 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-secondary z-40">
        <i class="fas fa-arrow-up"></i>
    </button>
    
    <!-- Include Footer -->
    <jsp:include page="footer.jsp" />
    
    <!-- Back to Top Script -->
    <script>
        // When the user scrolls down 20px from the top of the document, show the button
        window.onscroll = function() {scrollFunction()};
        
        function scrollFunction() {
            var backToTopBtn = document.getElementById("backToTop");
            if (document.body.scrollTop > 20 || document.documentElement.scrollTop > 20) {
                backToTopBtn.classList.remove("hidden");
                backToTopBtn.classList.add("block");
            } else {
                backToTopBtn.classList.remove("block");
                backToTopBtn.classList.add("hidden");
            }
        }
        
        // When the user clicks on the button, scroll to the top of the document
        function topFunction() {
            document.body.scrollTop = 0; // For Safari
            document.documentElement.scrollTop = 0; // For Chrome, Firefox, IE and Opera
        }
        
        // Mobile menu toggle
        document.addEventListener('DOMContentLoaded', function() {
            const mobileMenuButton = document.getElementById('mobile-menu-button');
            const mobileMenu = document.getElementById('mobile-menu');
            
            if (mobileMenuButton && mobileMenu) {
                mobileMenuButton.addEventListener('click', function() {
                    mobileMenu.classList.toggle('hidden');
                });
            }
            
            // Close mobile menu when clicking outside
            document.addEventListener('click', function(event) {
                if (!mobileMenu.contains(event.target) && !mobileMenuButton.contains(event.target)) {
                    mobileMenu.classList.add('hidden');
                }
            });
        });
    </script>
    
    <!-- Toast Notification -->
    <div id="toast" class="fixed top-4 right-4 max-w-xs bg-green-600 text-white px-4 py-2 rounded-md shadow-lg transform translate-x-full transition-transform duration-300 z-50">
        <div class="flex items-center">
            <i class="fas fa-check-circle mr-2"></i>
            <span id="toast-message">Action completed successfully!</span>
        </div>
    </div>
    
    <script>
        // Show toast notification
        function showToast(message, type = 'success') {
            const toast = document.getElementById('toast');
            const toastMessage = document.getElementById('toast-message');
            
            // Set message and style based on type
            toastMessage.textContent = message;
            
            // Remove all existing type classes
            toast.classList.remove('bg-green-600', 'bg-red-600', 'bg-yellow-500', 'bg-blue-500');
            
            // Add the appropriate class based on type
            switch(type) {
                case 'error':
                    toast.classList.add('bg-red-600');
                    break;
                case 'warning':
                    toast.classList.add('bg-yellow-500');
                    break;
                case 'info':
                    toast.classList.add('bg-blue-500');
                    break;
                default: // success
                    toast.classList.add('bg-green-600');
            }
            
            // Show the toast
            toast.classList.remove('translate-x-full');
            toast.classList.add('translate-x-0');
            
            // Hide the toast after 5 seconds
            setTimeout(() => {
                toast.classList.remove('translate-x-0');
                toast.classList.add('translate-x-full');
            }, 5000);
        }
        
        // Show any flash messages from the server
        <c:if test="${not empty requestScope.message}">
            showToast('${requestScope.message}');
        </c:if>
        
        <c:if test="${not empty requestScope.error}">
            showToast('${requestScope.error}', 'error');
        </c:if>
    </script>
</body>
</html>
