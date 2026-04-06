<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Login - ShopEasy</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<%@ include file="header.jsp"%>
</head>
<body class="font-sans bg-gray-50">

	<%
	String message = request.getParameter("message");
	%>
	<div class="max-w-md mx-auto px-4 py-24 sm:px-6">
		<div class="bg-white shadow-md rounded-lg overflow-hidden">
			<!-- Login Header -->
			<div class="px-6 py-8 border-b border-gray-200 bg-gray-50">
				<h2 class="text-2xl font-bold text-center text-gray-800">Welcome to ShopEasy</h2>
				<p class="mt-2 text-center text-gray-600">Sign in to your account</p>
				
				<%
				if (message != null) {
				%>
				<div class="mt-4 px-4 py-3 rounded-md bg-blue-50 text-blue-700">
					<p class="text-sm"><i class="fas fa-info-circle mr-2"></i><%=message%></p>
				</div>
				<%
				}
				%>
			</div>
			
			<!-- Login Form -->
			<div class="px-6 py-8">
				<form action="LoginSrv" method="post" class="space-y-6" onsubmit="return validateForm()">
						<% 
						String referer = request.getHeader("Referer");
						String redirectUrl = (referer != null && !referer.contains("login.jsp") && !referer.contains("register.jsp") && !referer.contains("LoginSrv")) ? 
							referer : "index.jsp";
						%>
						<input type="hidden" name="redirect" value="<%= redirectUrl %>">
						
						<%-- Display error message if any --%>
						<% 
						String error = request.getParameter("error");
						if (error != null && !error.isEmpty()) { 
						%>
						<div class="mt-4 px-4 py-3 rounded-md bg-red-50 text-red-700">
							<p class="text-sm"><i class="fas fa-exclamation-circle mr-2"></i><%= error %></p>
						</div>
						<% } %>
					<div>
						<label for="username" class="block text-sm font-medium text-gray-700">Email Address</label>
						<div class="mt-1 relative rounded-md shadow-sm">
							<div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
								<i class="fas fa-envelope text-gray-400"></i>
							</div>
							<input type="email" id="email" name="email" 
								class="block w-full pl-10 border-gray-300 rounded-md focus:ring-secondary focus:border-secondary" 
								placeholder="your.email@example.com" required>
						</div>
						<p id="emailError" class="mt-1 text-sm text-red-600 hidden"></p>
					</div>
					
					<div>
						<label for="password" class="block text-sm font-medium text-gray-700">Password</label>
						<div class="mt-1 relative rounded-md shadow-sm">
							<div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
								<i class="fas fa-lock text-gray-400"></i>
							</div>
							<div class="flex">
								<input type="password" id="password" name="password" 
									class="block w-full pl-10 border-gray-300 rounded-md focus:ring-secondary focus:border-secondary" 
									placeholder="••••••••" required minlength="6"
									oninput="validatePassword(this)">
								<button type="button" id="togglePassword" class="absolute inset-y-0 right-0 pr-3 flex items-center" tabindex="-1">
									<i class="fas fa-eye text-gray-400 hover:text-gray-600"></i>
								</button>
							</div>
						</div>
						<p id="passwordError" class="mt-1 text-sm text-red-600 hidden"></p>
					</div>
					
					<!-- Hidden input with default value as customer, usertype will be determined by LoginSrv -->
					<input type="hidden" name="usertype" value="customer" />
					
					<div class="flex items-center justify-between">
						<div class="flex items-center">
							<input id="remember-me" name="remember-me" type="checkbox" class="h-4 w-4 text-secondary focus:ring-secondary border-gray-300 rounded">
							<label for="remember-me" class="ml-2 block text-sm text-gray-900">Remember me</label>
						</div>
						
						<div class="text-sm">
							<a href="#" class="font-medium text-secondary hover:text-secondary-dark">Forgot your password?</a>
						</div>
					</div>
					
					<div>
						<button type="submit" class="w-full flex justify-center py-3 px-4 border border-transparent rounded-md shadow-sm text-sm font-medium text-white bg-secondary hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-secondary transition-colors duration-200">
							<i class="fas fa-sign-in-alt mr-2"></i> Sign In
						</button>
					</div>
					
					<div class="text-center mt-6">
						<p class="text-sm text-gray-600">Don't have an account? 
							<a href="register.jsp" class="font-medium text-secondary hover:text-secondary-dark">Register here</a>
						</p>
					</div>
				</form>
			</div>
		</div>
	</div>

	<%@ include file="footer.html" %>
	
	<script>
		function validateForm() {
			const email = document.getElementById('email').value.trim();
			const password = document.getElementById('password').value;
			
			if (!email) {
				showError('emailError', 'Email is required');
				return false;
			} else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
				showError('emailError', 'Please enter a valid email address');
				return false;
			}
			
			if (!password) {
				showError('passwordError', 'Password is required');
				return false;
			} else if (password.length < 6) {
				showError('passwordError', 'Password must be at least 6 characters long');
				return false;
			}
			
			// Show loading state
			const submitBtn = document.querySelector('button[type="submit"]');
			submitBtn.disabled = true;
			submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin mr-2"></i> Signing in...';
			
			return true;
		}
		
		function validatePassword(input) {
			const errorElement = document.getElementById('passwordError');
			if (input.value.length > 0 && input.value.length < 6) {
				showError('passwordError', 'Password must be at least 6 characters long');
			} else {
				hideError('passwordError');
			}
		}
		
		function showError(elementId, message) {
			const element = document.getElementById(elementId);
			element.textContent = message;
			element.classList.remove('hidden');
		}
		
		function hideError(elementId) {
			const element = document.getElementById(elementId);
			element.classList.add('hidden');
		}
		
		document.addEventListener('DOMContentLoaded', function() {
			// Password toggle functionality
			const togglePassword = document.getElementById('togglePassword');
			const password = document.getElementById('password');
			
			if (togglePassword && password) {
				togglePassword.addEventListener('click', function() {
					// Toggle the type attribute
					const type = password.getAttribute('type') === 'password' ? 'text' : 'password';
					password.setAttribute('type', type);
					
					// Toggle the icon
					const icon = this.querySelector('i');
					if (icon) {
						icon.classList.toggle('fa-eye');
						icon.classList.toggle('fa-eye-slash');
					}
				});
			}

			// Form validation
			const form = document.querySelector('form');
			const emailInput = document.getElementById('username');
			const emailError = document.getElementById('emailError');
			const passwordInput = document.getElementById('password');
			const passwordError = document.getElementById('passwordError');
			
			function validateEmail(email) {
				const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
				return re.test(String(email).toLowerCase());
			}
			
			if (emailInput && emailError) {
				emailInput.addEventListener('blur', function() {
					if (!this.value) {
						emailError.textContent = 'Email is required';
						emailError.classList.remove('hidden');
					} else if (!validateEmail(this.value)) {
						emailError.textContent = 'Please enter a valid email address';
						emailError.classList.remove('hidden');
					} else {
						emailError.classList.add('hidden');
					}
				});
			}
			
			if (passwordInput && passwordError) {
				passwordInput.addEventListener('blur', function() {
					if (!this.value) {
						passwordError.textContent = 'Password is required';
						passwordError.classList.remove('hidden');
					} else if (this.value.length < 4) {
						passwordError.textContent = 'Password must be at least 4 characters';
						passwordError.classList.remove('hidden');
					} else {
						passwordError.classList.add('hidden');
					}
				});
			}
			
			if (form && emailInput && emailError && passwordInput && passwordError) {
				form.addEventListener('submit', function(e) {
					let hasError = false;
					
					// Validate email
					if (!emailInput.value) {
						emailError.textContent = 'Email is required';
						emailError.classList.remove('hidden');
						hasError = true;
					} else if (!validateEmail(emailInput.value)) {
						emailError.textContent = 'Please enter a valid email address';
						emailError.classList.remove('hidden');
						hasError = true;
					}
					
					// Validate password
					if (!passwordInput.value) {
						passwordError.textContent = 'Password is required';
						passwordError.classList.remove('hidden');
						hasError = true;
					} else if (passwordInput.value.length < 4) {
						passwordError.textContent = 'Password must be at least 4 characters';
						passwordError.classList.remove('hidden');
						hasError = true;
					}
					
					if (hasError) {
						e.preventDefault();
					}
				});
			}
			
			// Clear error messages when inputs are focused
			if (emailInput && emailError) {
				emailInput.addEventListener('focus', function() {
					emailError.classList.add('hidden');
				});
			}
			
			if (passwordInput && passwordError) {
				passwordInput.addEventListener('focus', function() {
					passwordError.classList.add('hidden');
				});
			}
		});
	</script>
</body>
</html>