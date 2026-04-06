<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.shashi.service.impl.*, com.shashi.service.*,com.shashi.beans.*,java.util.*,javax.servlet.ServletOutputStream,java.io.*"%>
<%
/* Checking the user credentials */
String userName = (String) session.getAttribute("username");
String password = (String) session.getAttribute("password");

if (userName == null || password == null) {
    response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
    return;
}

@SuppressWarnings("unchecked")
List<CartBean> carts = (List<CartBean>) session.getAttribute("cart");
if (carts == null || carts.isEmpty()) {
    response.sendRedirect("cartDetails.jsp");
    return;
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Secure Checkout | ShopEasy</title>
    <meta charset="UTF-8">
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
    <style>
        .payment-option {
            transition: all 0.3s ease;
            border: 2px solid #e5e7eb;
        }
        .payment-option:hover {
            border-color: #2E933C;
            transform: translateY(-2px);
        }
        .payment-option.active {
            border-color: #2E933C;
            background-color: #f0fdf4;
        }
        .card-input-element {
            display: none;
        }
        .card-input {
            margin: 10px;
            padding: 20px;
            cursor: pointer;
        }
        .card-input-element:checked + .card-input {
            border: 2px solid #2E933C;
            border-radius: 8px;
            background-color: #f0fdf4;
        }
    </style>
</head>
<body class="font-sans bg-gray-50">
    <jsp:include page="header.jsp" />

    <div class="min-h-screen bg-gray-50 py-12 px-4 sm:px-6 lg:px-8">
        <div class="max-w-4xl mx-auto">
            <div class="text-center mb-8">
                <h1 class="text-3xl font-bold text-gray-900">Complete Your Purchase</h1>
                <p class="mt-2 text-gray-600">Choose your preferred payment method</p>
            </div>

            <!-- Progress Steps -->
            <div class="flex justify-center mb-12">
                <div class="flex items-center">
                    <div class="flex items-center text-secondary">
                        <div class="w-8 h-8 rounded-full bg-secondary flex items-center justify-center text-white">
                            <i class="fas fa-shopping-cart text-sm"></i>
                        </div>
                        <div class="ml-2 text-sm font-medium">Cart</div>
                    </div>
                    <div class="w-16 h-1 bg-gray-200 mx-2"></div>
                    <div class="flex items-center text-secondary">
                        <div class="w-8 h-8 rounded-full bg-secondary flex items-center justify-center text-white">
                            <i class="fas fa-truck text-sm"></i>
                        </div>
                        <div class="ml-2 text-sm font-medium">Shipping</div>
                    </div>
                    <div class="w-16 h-1 bg-gray-200 mx-2"></div>
                    <div class="flex items-center font-bold text-secondary">
                        <div class="w-8 h-8 rounded-full bg-secondary flex items-center justify-center text-white">
                            <i class="fas fa-credit-card text-sm"></i>
                        </div>
                        <div class="ml-2 text-sm">Payment</div>
                    </div>
                </div>
            </div>

            <div class="bg-white shadow-lg rounded-xl overflow-hidden">
                <div class="p-6 md:p-8">
                    <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
                        <!-- Left Column - Payment Methods -->
                        <div class="lg:col-span-2 space-y-6">
                            <div>
                                <h2 class="text-xl font-bold text-gray-900 mb-6">Payment Method</h2>
                                
                                <!-- Payment Options -->
                                <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                                    <!-- Credit/Debit Card -->
                                    <div>
                                        <input type="radio" name="paymentMethod" id="creditCard" value="creditCard" class="card-input-element" checked>
                                        <label for="creditCard" class="block h-full">
                                            <div class="card-input p-4 rounded-lg border-2 border-gray-200 hover:border-secondary transition-all duration-200 h-full flex flex-col justify-between">
                                                <div class="flex items-start">
                                                    <div class="flex-shrink-0 p-2 bg-green-50 rounded-lg">
                                                        <i class="fas fa-credit-card text-2xl text-secondary"></i>
                                                    </div>
                                                    <div class="ml-3">
                                                        <h3 class="text-base font-semibold text-gray-900">Credit/Debit Card</h3>
                                                        <p class="text-sm text-gray-500 mt-1">Pay using your credit or debit card</p>
                                                    </div>
                                                </div>
                                                <div class="mt-3 flex space-x-2">
                                                    <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/visa/visa-original.svg" alt="Visa" class="h-6 opacity-70 hover:opacity-100 transition-opacity">
                                                    <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/mastercard/mastercard-original.svg" alt="Mastercard" class="h-6 opacity-70 hover:opacity-100 transition-opacity">
                                                    <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/apple/apple-original.svg" alt="Apple Pay" class="h-6 opacity-70 hover:opacity-100 transition-opacity">
                                                </div>
                                            </div>
                                        </label>
                                    </div>
                                    
                                    <!-- UPI Payment -->
                                    <div>
                                        <input type="radio" name="paymentMethod" id="upi" value="upi" class="card-input-element">
                                        <label for="upi" class="block h-full">
                                            <div class="card-input p-4 rounded-lg border-2 border-gray-200 hover:border-secondary transition-all duration-200 h-full flex flex-col justify-between">
                                                <div class="flex items-start">
                                                    <div class="flex-shrink-0 p-2 bg-blue-50 rounded-lg">
                                                        <i class="fas fa-mobile-alt text-2xl text-blue-600"></i>
                                                    </div>
                                                    <div class="ml-3">
                                                        <h3 class="text-base font-semibold text-gray-900">UPI Payment</h3>
                                                        <p class="text-sm text-gray-500 mt-1">Pay using any UPI app</p>
                                                    </div>
                                                </div>
                                                <div class="mt-3 flex space-x-2">
                                                    <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/e/e1/Google_Pay_%28GPay%29_Logo_%282018-2020%29.svg/1200px-Google_Pay_%28GPay%29_Logo_%282018-2020%29.svg.png" alt="Google Pay" class="h-6 opacity-70 hover:opacity-100 transition-opacity">
                                                    <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/f/fa/PhonePe_Logo.svg/1200px-PhonePe_Logo.svg.png" alt="PhonePe" class="h-6 opacity-70 hover:opacity-100 transition-opacity">
                                                    <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Paytm_Logo_%28standalone%29.svg/1200px-Paytm_Logo_%28standalone%29.svg.png" alt="Paytm" class="h-6 opacity-70 hover:opacity-100 transition-opacity">
                                                </div>
                                            </div>
                                        </label>
                                    </div>
                                    
                                    <!-- Net Banking -->
                                    <div>
                                        <input type="radio" name="paymentMethod" id="netBanking" value="netBanking" class="card-input-element">
                                        <label for="netBanking" class="block h-full">
                                            <div class="card-input p-4 rounded-lg border-2 border-gray-200 hover:border-secondary transition-all duration-200 h-full">
                                                <div class="flex items-start">
                                                    <div class="flex-shrink-0 p-2 bg-purple-50 rounded-lg">
                                                        <i class="fas fa-university text-2xl text-purple-600"></i>
                                                    </div>
                                                    <div class="ml-3">
                                                        <h3 class="text-base font-semibold text-gray-900">Net Banking</h3>
                                                        <p class="text-sm text-gray-500 mt-1">Pay using your bank account</p>
                                                    </div>
                                                </div>
                                            </div>
                                        </label>
                                    </div>
                                    
                                    <!-- Cash on Delivery -->
                                    <div>
                                        <input type="radio" name="paymentMethod" id="cod" value="cod" class="card-input-element">
                                        <label for="cod" class="block h-full">
                                            <div class="card-input p-4 rounded-lg border-2 border-gray-200 hover:border-secondary transition-all duration-200 h-full">
                                                <div class="flex items-start">
                                                    <div class="flex-shrink-0 p-2 bg-green-50 rounded-lg">
                                                        <i class="fas fa-truck text-2xl text-green-600"></i>
                                                    </div>
                                                    <div class="ml-3">
                                                        <h3 class="text-base font-semibold text-gray-900">Cash on Delivery</h3>
                                                        <p class="text-sm text-gray-500 mt-1">Pay in cash when delivered</p>
                                                    </div>
                                                </div>
                                            </div>
                                        </label>
                                    </div>
                                </div>
                                </div>
                                
                                <!-- Credit Card Form (initially visible) -->
                                <form id="creditCardForm" action="./OrderServlet" method="post" class="mt-8 space-y-6">
                                    <input type="hidden" name="paymentType" value="card">
                                    <input type="hidden" name="amount" value="<%=request.getParameter("amount")%>">
                                    
                                    <h3 class="text-lg font-semibold text-gray-900">Enter Card Details</h3>
                                    <div class="space-y-5">
                                        <div>
                                            <label for="cardholder" class="block text-sm font-medium text-gray-700 mb-2">Cardholder Name <span class="text-red-500">*</span></label>
                                            <input type="text" id="cardholder" name="cardholder" required
                                                class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-secondary focus:border-transparent transition-all duration-200"
                                                placeholder="Name on card"
                                                placeholder="John Doe">
                                        </div>
                                        
                                        <div>
                                            <label for="cardnumber" class="block text-sm font-medium text-gray-700 mb-2">Card Number</label>
                                            <div class="relative">
                                                <input type="text" id="cardnumber" name="cardnumber" required
                                                    class="w-full px-4 py-3 pl-12 border border-gray-300 rounded-lg focus:ring-2 focus:ring-secondary focus:border-transparent transition-all duration-200"
                                                    placeholder="4242 4242 4242 4242" pattern="[0-9\s]{13,19}" maxlength="19">
                                                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                                    <i class="far fa-credit-card text-gray-400"></i>
                                                </div>
                                            </div>
                                        </div>
                                        
                                        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                                            <!-- Card Number -->
                                            <div class="md:col-span-2">
                                                <label for="cardNumber" class="block text-sm font-medium text-gray-700 mb-2">Card Number <span class="text-red-500">*</span></label>
                                                <div class="relative">
                                                    <input type="text" id="cardNumber" name="cardNumber" required
                                                        class="w-full px-4 py-3 pr-12 border border-gray-300 rounded-lg focus:ring-2 focus:ring-secondary focus:border-transparent transition-all duration-200"
                                                        placeholder="0000 0000 0000 0000" pattern="[0-9\s]{13,19}" maxlength="19">
                                                    <div class="absolute inset-y-0 right-0 pr-3 flex items-center">
                                                        <i class="far fa-credit-card text-gray-400"></i>
                                                    </div>
                                                </div>
                                                <p class="mt-1 text-xs text-gray-500">Enter the 16-digit number on your card</p>
                                            </div>

                                            <!-- Expiry Date -->
                                            <div>
                                                <label class="block text-sm font-medium text-gray-700 mb-2">Expiry Date <span class="text-red-500">*</span></label>
                                                <div class="grid grid-cols-2 gap-4">
                                                    <div class="relative">
                                                        <select id="expiryMonth" name="expiryMonth" class="w-full px-4 py-3 pr-10 border border-gray-300 rounded-lg appearance-none focus:ring-2 focus:ring-secondary focus:border-transparent transition-all duration-200" required>
                                                            <option value="" disabled selected>Month</option>
                                                            <option value="01">01 - January</option>
                                                            <option value="02">02 - February</option>
                                                            <option value="03">03 - March</option>
                                                            <option value="04">04 - April</option>
                                                            <option value="05">05 - May</option>
                                                            <option value="06">06 - June</option>
                                                            <option value="07">07 - July</option>
                                                            <option value="08">08 - August</option>
                                                            <option value="09">09 - September</option>
                                                            <option value="10">10 - October</option>
                                                            <option value="11">11 - November</option>
                                                            <option value="12">12 - December</option>
                                                        </select>
                                                        <div class="absolute inset-y-0 right-0 flex items-center pr-3 pointer-events-none">
                                                            <i class="fas fa-chevron-down text-gray-400"></i>
                                                        </div>
                                                    </div>
                                                    <div class="relative">
                                                        <select id="expiryYear" name="expiryYear" class="w-full px-4 py-3 pr-10 border border-gray-300 rounded-lg appearance-none focus:ring-2 focus:ring-secondary focus:border-transparent transition-all duration-200" required>
                                                            <option value="" disabled selected>Year</option>
                                                            <% 
                                                            int currentYear = java.time.Year.now().getValue();
                                                            for (int i = 0; i < 10; i++) { 
                                                            %>
                                                            <option value="<%= (currentYear + i) %>"><%= (currentYear + i) %></option>
                                                            <% } %>
                                                        </select>
                                                        <div class="absolute inset-y-0 right-0 flex items-center pr-3 pointer-events-none">
                                                            <i class="fas fa-chevron-down text-gray-400"></i>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <!-- CVV -->
                                            <div>
                                                <label for="cvv" class="block text-sm font-medium text-gray-700 mb-2">CVV <span class="text-red-500">*</span></label>
                                                <div class="relative">
                                                    <input type="text" id="cvv" name="cvv" required
                                                        class="w-full px-4 py-3 pr-12 border border-gray-300 rounded-lg focus:ring-2 focus:ring-secondary focus:border-transparent transition-all duration-200"
                                                        placeholder="•••" pattern="[0-9]{3,4}" maxlength="4">
                                                    <div class="absolute inset-y-0 right-0 pr-3 flex items-center">
                                                        <i class="far fa-question-circle text-gray-400 hover:text-gray-600 cursor-help" title="3 or 4 digits on the back of your card"></i>
                                                    </div>
                                                </div>
                                                <p class="mt-1 text-xs text-gray-500">3 or 4 digits on the back of your card</p>
                                            </div>

                                            <!-- Cardholder Name -->
                                            <div class="md:col-span-2">
                                                <label for="cardName" class="block text-sm font-medium text-gray-700 mb-2">Cardholder Name <span class="text-red-500">*</span></label>
                                                <input type="text" id="cardName" name="cardName" required
                                                    class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-secondary focus:border-transparent transition-all duration-200"
                                                    placeholder="Name on card">
                                            </div>

                                            <!-- Save Card Option -->
                                            <div class="md:col-span-2 mt-2">
                                                <div class="flex items-start">
                                                    <div class="flex items-center h-5">
                                                        <input id="saveCard" name="saveCard" type="checkbox" class="h-4 w-4 text-secondary focus:ring-secondary border-gray-300 rounded">
                                                    </div>
                                                    <div class="ml-3 text-sm">
                                                        <label for="saveCard" class="font-medium text-gray-700">Save card for future payments</label>
                                                        <p class="text-gray-500">Your payment details will be securely encrypted</p>
                                                    </div>
                                                </div>
                                            </div>

                                            <!-- Submit Button -->
                                            <div class="md:col-span-2 pt-2">
                                                <button type="submit" class="w-full flex justify-center items-center py-4 px-6 border border-transparent rounded-xl shadow-sm text-base font-medium text-white bg-secondary hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-secondary transition-all duration-200 transform hover:scale-105">
                                                    <i class="fas fa-lock mr-2"></i>
                                                    Pay Rs. <%= request.getParameter("amount") != null ? request.getParameter("amount") : "0.00" %>
                                                    <i class="fas fa-arrow-right ml-2"></i>
                                                </button>
                                            </div>
            <div class="mt-6 text-center">
                <a href="cartDetails.jsp" class="text-blue-600 hover:text-blue-800 text-sm font-medium">
                    <i class="fas fa-arrow-left mr-1"></i> Return to Cart
                </a>
            </div>
        </div>
    </div>
    <div>
        <select id="expiryYear" name="expiryYear" class="form-select w-full px-4 py-3 rounded-lg border-2 border-gray-200 focus:border-blue-500 focus:ring-2 focus:ring-blue-100 transition-all duration-200" required>
            <option value="" disabled selected>Year</option>
            <% 
            int expiryCurrentYear = java.time.Year.now().getValue();
            for (int i = 0; i < 10; i++) { 
            %>
            <option value="<%= (expiryCurrentYear + i) %>"><%= (expiryCurrentYear + i) %></option>
            <% } %>
        </select>
    </div>
</div>
<p class="mt-1 text-xs text-red-600 hidden" id="expiryError">Please select expiry date</p>
</div>

<div>
    <label for="cvv" class="block text-sm font-medium text-gray-700 mb-1">CVV <span class="text-red-500">*</span></label>
    <div class="relative">
        <input type="password" id="cvv" name="cvv" 
               class="form-input w-full px-4 py-3 rounded-lg border-2 border-gray-200 focus:border-blue-500 focus:ring-2 focus:ring-blue-100 transition-all duration-200" 
               placeholder="•••"
               maxlength="4"
               pattern="\d{3,4}"
               required>
        <div class="absolute inset-y-0 right-0 pr-3 flex items-center">
            <i class="far fa-question-circle text-gray-400 cursor-help" title="3 or 4 digit code on the back of your card"></i>
        </div>
    </div>
    <p class="mt-1 text-xs text-red-600 hidden" id="cvvError">Please enter a valid CVV</p>
</div>
</div>

<div>
    <label for="cardName" class="block text-sm font-medium text-gray-700 mb-1">Name on Card <span class="text-red-500">*</span></label>
    <input type="text" id="cardName" name="cardName" 
           class="form-input w-full px-4 py-3 rounded-lg border-2 border-gray-200 focus:border-blue-500 focus:ring-2 focus:ring-blue-100 transition-all duration-200" 
           placeholder="John Doe"
           required>
    <p class="mt-1 text-xs text-red-600 hidden" id="nameError">Please enter the name on card</p>
</div>

<div class="flex items-center">
    <input id="saveCard" name="saveCard" type="checkbox" 
           class="h-5 w-5 text-blue-600 focus:ring-blue-500 border-gray-300 rounded">
    <label for="saveCard" class="ml-3 block text-sm text-gray-700">
        Save this card for future payments
    </label>
</div>
</div>
</div>

<!-- UPI Payment Form -->
<form id="upiForm" action="./OrderServlet" method="post" class="mt-6 p-6 bg-gray-50 rounded-lg border border-gray-200 hidden">
    <input type="hidden" name="paymentType" value="upi">
    <input type="hidden" name="amount" value="<%=request.getParameter("amount")%>">
    
    <h3 class="text-lg font-medium text-gray-900 mb-4">UPI Payment</h3>
    <div class="space-y-4">
        <div>
            <label for="upiId" class="block text-sm font-medium text-gray-700 mb-2">UPI ID <span class="text-red-500">*</span></label>
            <div class="relative">
                <input type="text" id="upiId" name="upiId" required
                    class="w-full px-4 py-3 pr-12 border border-gray-300 rounded-lg focus:ring-2 focus:ring-secondary focus:border-transparent transition-all duration-200"
                    placeholder="yourname@upi" pattern="[a-zA-Z0-9.-_]{2,49}@[a-zA-Z]{2,}">
                <div class="absolute inset-y-0 right-0 pr-3 flex items-center">
                    <i class="fas fa-at text-gray-400"></i>
                </div>
            </div>
            <p class="mt-1 text-xs text-gray-500">Enter your UPI ID (e.g., yourname@upi)</p>
        </div>
        
        <div class="grid grid-cols-2 gap-4">
            <button type="button" class="flex items-center justify-center px-4 py-3 border border-gray-300 rounded-lg bg-white text-gray-700 hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500">
                <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/e/e1/Google_Pay_%28GPay%29_Logo_%282018-2020%29.svg/1200px-Google_Pay_%28GPay%29_Logo_%282018-2020%29.svg.png" alt="Google Pay" class="h-6 mr-2">
                Pay
            </button>
            <button type="button" class="flex items-center justify-center px-4 py-3 border border-gray-300 rounded-lg bg-white text-gray-700 hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500">
                <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/f/fa/PhonePe_Logo.svg/1200px-PhonePe_Logo.svg.png" alt="PhonePe" class="h-6 mr-2">
                Pay
            </button>
        </div>
        
        <div class="pt-2">
            <button type="submit" class="w-full flex justify-center items-center py-3 px-6 border border-transparent rounded-lg shadow-sm text-base font-medium text-white bg-purple-600 hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500 transition-all duration-200">
                <i class="fas fa-mobile-alt mr-2"></i>
                Pay via UPI
            </button>
        </div>
    </div>
</form>

<!-- Net Banking Form -->
<form id="netBankingForm" action="./OrderServlet" method="post" target="_blank" class="mt-6 p-6 bg-gray-50 rounded-lg border border-gray-200 hidden">
    <input type="hidden" name="paymentType" value="netbanking">
    <input type="hidden" name="amount" value="<%=request.getParameter("amount")%>">
    
    <h3 class="text-lg font-medium text-gray-900 mb-4">Net Banking</h3>
    <div class="space-y-4">
        <div>
            <label for="bankSelect" class="block text-sm font-medium text-gray-700 mb-2">Select Bank <span class="text-red-500">*</span></label>
            <div class="relative">
                <select id="bankSelect" name="bankSelect" required
                    class="w-full px-4 py-3 pr-10 border border-gray-300 rounded-lg appearance-none focus:ring-2 focus:ring-secondary focus:border-transparent transition-all duration-200">
                    <option value="" disabled selected>Select your bank</option>
                    <option value="sbi">State Bank of India</option>
                    <option value="hdfc">HDFC Bank</option>
                    <option value="icici">ICICI Bank</option>
                    <option value="axis">Axis Bank</option>
                    <option value="pnb">Punjab National Bank</option>
                </select>
                <div class="absolute inset-y-0 right-0 flex items-center pr-3 pointer-events-none">
                    <i class="fas fa-chevron-down text-gray-400"></i>
                </div>
            </div>
        </div>
        
        <div class="grid grid-cols-2 gap-4">
            <div class="flex items-center justify-center p-3 border border-gray-200 rounded-lg bg-gray-50">
                <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/c/cc/SBI-logo.svg/1200px-SBI-logo.svg.png" alt="SBI" class="h-6">
            </div>
            <div class="flex items-center justify-center p-3 border border-gray-200 rounded-lg bg-gray-50">
                <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/HDFC_Bank_Logo.png/1200px-HDFC_Bank_Logo.png" alt="HDFC" class="h-6">
            </div>
            <div class="flex items-center justify-center p-3 border border-gray-200 rounded-lg bg-gray-50">
                <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/1/12/ICICI_Bank_Logo.svg/1200px-ICICI_Bank_Logo.svg.png" alt="ICICI" class="h-6">
            </div>
            <div class="flex items-center justify-center p-3 border border-gray-200 rounded-lg bg-gray-50">
                <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/1/16/Axis_Bank_logo.svg/1200px-Axis_Bank_logo.svg.png" alt="Axis" class="h-5">
            </div>
        </div>
        
        <div class="bg-blue-50 p-3 rounded-lg text-sm text-blue-700">
            <p>You'll be redirected to your bank's secure payment page to complete the transaction.</p>
        </div>
        
        <div class="pt-2">
            <button type="submit" class="w-full flex justify-center items-center py-3 px-6 border border-transparent rounded-lg shadow-sm text-base font-medium text-white bg-indigo-600 hover:bg-indigo-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-indigo-500 transition-all duration-200">
                <i class="fas fa-university mr-2"></i>
                Pay via Net Banking
            </button>
        </div>
    </div>
</form>

<!-- Cash on Delivery Message (initially hidden) -->
<div id="codMessage" class="mt-6 p-6 bg-green-50 rounded-lg border border-green-200 hidden">
    <div class="flex items-start">
        <div class="flex-shrink-0 pt-0.5">
            <i class="fas fa-info-circle text-green-500 text-xl"></i>
        </div>
        <div class="ml-3">
            <h3 class="text-lg font-medium text-green-800">Cash on Delivery</h3>
            <div class="mt-2 text-sm text-green-700">
                <p>You'll pay in cash when your order is delivered. Please have the exact amount ready.</p>
                <p class="mt-2 font-medium">Order Amount: <span class="text-green-900">Rs. ${param.amount}</span></p>
            </div>
        </div>
    </div>
</div>
        
<form id="codFormSubmit" action="./OrderServlet" method="post">
    <input type="hidden" name="paymentType" value="cod">
    <input type="hidden" name="amount" value="<%=request.getParameter("amount")%>">
    <button type="submit"
        class="w-full bg-green-600 hover:bg-green-700 text-white font-medium py-2 px-4 rounded-md transition-colors">
        Place Order (Cash on Delivery)
    </button>
</form>
</div>
</div>
</div>

<!-- Right Column - Order Summary -->
<div class="md:col-span-1">
    <div class="bg-gray-50 p-6 rounded-lg border border-gray-200">
        <h2 class="text-lg font-medium text-gray-900 mb-4">Order Summary</h2>
        <div class="space-y-4">
            <div class="flex justify-between">
                <span class="text-gray-600">Subtotal</span>
                <span class="font-medium">Rs. <%=String.format("%.2f", Double.parseDouble(request.getParameter("amount")) - 40)%></span>
            </div>
            <div class="flex justify-between">
                <span class="text-gray-600">Shipping</span>
                <span class="font-medium">Rs. 40.00</span>
            </div>
            <div class="border-t border-gray-200 pt-4 mt-4">
                <div class="flex justify-between text-lg font-bold">
                    <span>Total</span>
                    <span>Rs. <%=request.getParameter("amount")%></span>
                </div>
            </div>
        </div>
        
        <div class="mt-6">
            <div class="flex items-center">
                <i class="fas fa-lock text-green-600 mr-2"></i>
                <span class="text-sm text-gray-500">Secure payment processing</span>
            </div>
            <div class="mt-2 flex justify-center space-x-4">
                <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/visa/visa-original.svg" alt="Visa" class="h-8">
                <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/mastercard/mastercard-original.svg" alt="Mastercard" class="h-8">
                <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/paypal/paypal-original.svg" alt="PayPal" class="h-8">
            </div>
        </div>
    </div>
</div>
</div>
</div>

<div class="mt-6 text-center">
    <a href="cartDetails.jsp" class="text-blue-600 hover:text-blue-800 text-sm font-medium">
        <i class="fas fa-arrow-left mr-1"></i> Return to Cart
    </a>
</div>
</div>
</div>

<%@ include file="footer.html"%>
    
<script src="https://cdn.jsdelivr.net/npm/alpinejs@2.8.2/dist/alpine.min.js" defer></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script>
    document.addEventListener('DOMContentLoaded', function() {
        // DOM Elements
        const paymentMethods = document.querySelectorAll('input[name="paymentMethod"]');
        const paymentSections = {
            'creditCard': document.getElementById('creditCardForm'),
            'upi': document.getElementById('upiForm'),
            'netBanking': document.getElementById('netBankingForm'),
            'cod': document.getElementById('codMessage')
        };
        const payNowBtn = document.getElementById('payNowBtn');
        const codFormSubmit = document.getElementById('codFormSubmit');
        let currentPaymentMethod = 'creditCard';

        // Initialize payment method
        function initPaymentMethods() {
            // Hide all sections first
            Object.values(paymentSections).forEach(section => {
                if (section) section.classList.add('hidden');
            });
            
            // Show/hide payment button based on selected method
            if (currentPaymentMethod === 'cod') {
                if (payNowBtn) payNowBtn.closest('form').classList.add('hidden');
                if (codFormSubmit) codFormSubmit.classList.remove('hidden');
            } else {
                if (payNowBtn) payNowBtn.closest('form').classList.remove('hidden');
                if (codFormSubmit) codFormSubmit.classList.add('hidden');
            }
            
            // Show selected payment section
            if (paymentSections[currentPaymentMethod]) {
                paymentSections[currentPaymentMethod].classList.remove('hidden');
            }
        }

        // Add change event listeners to payment method radio buttons
        paymentMethods.forEach(method => {
            method.addEventListener('change', function() {
                currentPaymentMethod = this.value;
                initPaymentMethods();
            });
        });

        // Format card number input
        const cardNumberInput = document.getElementById('cardNumber');
        if (cardNumberInput) {
            cardNumberInput.addEventListener('input', function(e) {
                let value = e.target.value.replace(/\D/g, '');
                value = value.replace(/(\d{4})(?=\d)/g, '$1 ');
                e.target.value = value.trim();
                validateCardNumber();
            });
        }

        // CVV input formatting
        const cvvInput = document.getElementById('cvv');
        if (cvvInput) {
            cvvInput.addEventListener('input', function(e) {
                e.target.value = e.target.value.replace(/\D/g, '').slice(0, 4);
                validateCVV();
            });
        }

        // Card name validation
        const cardNameInput = document.getElementById('cardName');
        if (cardNameInput) {
            cardNameInput.addEventListener('input', validateCardName);
        }

        // UPI ID validation
        const upiIdInput = document.getElementById('upiId');
        if (upiIdInput) {
            upiIdInput.addEventListener('input', validateUpiId);
        }

        // Validation functions
        function validateCardNumber() {
            const errorElement = document.getElementById('cardNumberError');
            const cardNumber = cardNumberInput.value.replace(/\s+/g, '');
            const isValid = /^\d{13,19}$/.test(cardNumber);
            
            toggleError(cardNumberInput, errorElement, isValid, 'Please enter a valid card number');
            return isValid;
        }

        function validateCVV() {
            const errorElement = document.getElementById('cvvError');
            const cvv = cvvInput.value;
            const isValid = /^\d{3,4}$/.test(cvv);
            
            toggleError(cvvInput, errorElement, isValid, 'Please enter a valid CVV');
            return isValid;
        }

        function validateCardName() {
            const errorElement = document.getElementById('nameError');
            const isValid = cardNameInput.value.trim().length >= 3;
            
            toggleError(cardNameInput, errorElement, isValid, 'Please enter the name on card');
            return isValid;
        }

        function validateUpiId() {
            const errorElement = document.getElementById('upiError');
            const upiId = upiIdInput.value.trim();
            const isValid = /^[a-zA-Z0-9._-]+@[a-zA-Z0-9]+$/.test(upiId);
            
            toggleError(upiIdInput, errorElement, !upiId || isValid, 'Please enter a valid UPI ID');
            return isValid || !upiId;
        }

        function toggleError(input, errorElement, isValid, errorMessage) {
            if (!isValid && input.value.trim() !== '') {
                input.classList.add('border-red-500', 'bg-red-50');
                input.classList.remove('border-gray-200');
                if (errorElement) {
                    errorElement.textContent = errorMessage;
                    errorElement.classList.remove('hidden');
                }
            } else {
                input.classList.remove('border-red-500', 'bg-red-50');
                input.classList.add('border-gray-200');
                if (errorElement) {
                    errorElement.classList.add('hidden');
                }
            }
        }

        // Form submission
        const paymentForm = document.getElementById('paymentForm');
        if (paymentForm) {
            paymentForm.addEventListener('submit', function(e) {
                e.preventDefault();
                
                let isValid = true;
                
                // Validate based on selected payment method
                switch(currentPaymentMethod) {
                    case 'creditCard':
                        isValid = validateCardNumber() && validateCVV() && validateCardName();
                        break;
                    case 'upi':
                        isValid = validateUpiId();
                        break;
                    // Add validation for other payment methods if needed
                }
                
                if (isValid) {
                    // Show loading state
                    const originalBtnText = payNowBtn.innerHTML;
                    payNowBtn.disabled = true;
                    payNowBtn.innerHTML = '<i class="fas fa-spinner fa-spin mr-2"></i> Processing...';
                    
                    // Simulate API call
                    setTimeout(() => {
                        // Reset button state
                        payNowBtn.disabled = false;
                        payNowBtn.innerHTML = originalBtnText;
                        
                        // Show success message
                        showSuccess('Payment successful! Your order has been placed.');
                        
                        // Redirect to order confirmation page after 2 seconds
                        setTimeout(() => {
                            window.location.href = 'orderConfirmation.jsp';
                        }, 2000);
                        
                    }, 1500);
                } else {
                    showError('Please fill in all required fields correctly.');
                }
            });
        }

        // Helper functions for showing messages
        function showSuccess(message) {
            Swal.fire({
                icon: 'success',
                title: 'Success!',
                text: message,
                showConfirmButton: false,
                timer: 2000
            });
        }

        function showError(message) {
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: message,
                confirmButtonColor: '#3085d6',
            });
        }

        // QR Code scanner button
        const scanQrCodeBtn = document.getElementById('scanQrCode');
        if (scanQrCodeBtn) {
            scanQrCodeBtn.addEventListener('click', function() {
                // In a real app, this would open the device camera for QR scanning
                alert('QR code scanning would be implemented here in a production environment.');
            });
        }

        // Initialize the page
        initPaymentMethods();
    });
</script>
            // Format expiry month
            const expMonthInput = document.getElementById('expmonth');
            if (expMonthInput) {
                expMonthInput.addEventListener('input', function(e) {
                    let value = e.target.value;
                        e.target.value = value.slice(0, 2);
                    }
                });
            }
            
            // Format expiry year
            const expYearInput = document.getElementById('expyear');
            if (expYearInput) {
                expYearInput.addEventListener('input', function(e) {
                    let value = e.target.value;
                    if (value.length > 4) {
                        e.target.value = value.slice(0, 4);
                    }
                });
            }
            
            // Format CVV
            const cvvInput = document.getElementById('cvv');
            if (cvvInput) {
                cvvInput.addEventListener('input', function(e) {
                    let value = e.target.value;
                    if (value.length > 4) {
                        e.target.value = value.slice(0, 4);
                    }
                });
            }
        });
    </script>
</body>
</html>