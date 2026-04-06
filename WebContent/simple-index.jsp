<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<base href="${pageContext.request.contextPath}/" />
<title>ShopEasy - Simple Test</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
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
        <div class="text-center mb-12">
            <h1 class="text-4xl font-bold text-gray-900 mb-4">Welcome to ShopEasy</h1>
            <p class="text-lg text-gray-600 max-w-3xl mx-auto">Your one-stop shop for all your electronic needs.</p>
        </div>

        <div class="bg-white shadow-md rounded-lg p-8 mb-12">
            <h2 class="text-2xl font-bold text-gray-900 mb-6">Simple Test Page</h2>
            <p class="text-gray-600 mb-4">This is a simplified version of the index page to test the JSP compilation.</p>
            <p class="text-gray-600 mb-4">Current time: <%= new java.util.Date() %></p>
            
            <div class="mt-8">
                <a href="test.jsp" class="inline-flex items-center justify-center px-5 py-3 border border-transparent text-base font-medium rounded-md text-white bg-secondary hover:bg-green-700">
                    View Test Page
                </a>
                <a href="classloader.jsp" class="ml-4 inline-flex items-center justify-center px-5 py-3 border border-gray-300 text-base font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50">
                    Check Class Loading
                </a>
                <a href="login.jsp" class="ml-4 inline-flex items-center justify-center px-5 py-3 border border-gray-300 text-base font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50">
                    Login Page
                </a>
                <a href="register.jsp" class="ml-4 inline-flex items-center justify-center px-5 py-3 border border-gray-300 text-base font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50">
                    Register Page
                </a>
            </div>
        </div>
    </div>

    <%@ include file="footer.html"%>
</body>
</html>
