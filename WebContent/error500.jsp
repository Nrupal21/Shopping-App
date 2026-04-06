<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" isErrorPage="true"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Error Page</title>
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
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap">
<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.1.1/css/all.min.css">
</head>
<body class="bg-gray-50 min-h-screen">
    <%@ include file="header.jsp"%>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
        <div class="bg-white shadow-md rounded-lg p-8 max-w-3xl mx-auto">
            <div class="text-center">
                <i class="fas fa-exclamation-triangle text-5xl text-red-500 mb-4"></i>
                <h1 class="text-3xl font-bold text-gray-900 mb-2">Server Error</h1>
                <p class="text-lg text-gray-600 mb-6">We're sorry, but something went wrong on our end.</p>
                
                <div class="bg-red-50 border border-red-200 rounded-md p-4 mb-6 text-left">
                    <p class="text-sm text-red-800 font-medium">Error Details:</p>
                    <pre class="mt-2 text-xs text-red-800 overflow-auto max-h-48 p-2 bg-red-100 rounded">
                        <%= exception != null ? exception.getMessage() : "Unknown error" %>
                    </pre>
                </div>
                
                <div class="flex flex-col sm:flex-row justify-center gap-4">
                    <a href="index.jsp" class="inline-flex items-center justify-center px-5 py-3 border border-transparent text-base font-medium rounded-md text-white bg-secondary hover:bg-green-700 transition-colors duration-200">
                        <i class="fas fa-home mr-2"></i> Return to Home
                    </a>
                    <button onclick="window.history.back()" class="inline-flex items-center justify-center px-5 py-3 border border-gray-300 text-base font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 transition-colors duration-200">
                        <i class="fas fa-arrow-left mr-2"></i> Go Back
                    </button>
                </div>
            </div>
        </div>
    </div>

    <%@ include file="footer.html"%>
</body>
</html>
