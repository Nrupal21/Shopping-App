<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Register - ShopEasy</title>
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
</head>
<body class="font-sans bg-gray-50">

	<%@ include file="header.jsp"%>
	<%
	String message = request.getParameter("message");
	%>

	<div class="max-w-2xl mx-auto px-4 py-8 sm:px-6 lg:px-8">
		<div class="bg-white rounded-xl shadow-md overflow-hidden">
			<!-- Registration Header -->
			<div class="px-6 py-8 border-b border-gray-200 bg-gray-50">
				<h2 class="text-2xl font-bold text-center text-gray-800">Create Your Account</h2>
				<p class="mt-2 text-center text-gray-600">Join ShopEasy and discover amazing products</p>
				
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
			
			<!-- Registration Form -->
			<div class="px-6 py-8">
				<form id="registrationForm" action="./UserSrv?action=register" method="post" class="space-y-6" onsubmit="return validateForm()">
					<!-- Personal Information -->
					<div class="grid grid-cols-1 gap-y-6 gap-x-4 sm:grid-cols-2">
						<div>
							<label for="username" class="block text-sm font-medium text-gray-700">Full Name</label>
							<div class="mt-1 relative rounded-md shadow-sm">
								<div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
									<i class="fas fa-user text-gray-400"></i>
								</div>
								<input type="text" id="username" name="username" 
									class="block w-full pl-10 border-gray-300 rounded-md focus:ring-secondary focus:border-secondary" 
									placeholder="John Doe" required>
							</div>
							<p id="nameError" class="mt-1 text-sm text-red-600 hidden"></p>
						</div>
						
						<div>
							<label for="email" class="block text-sm font-medium text-gray-700">Email Address</label>
							<div class="mt-1 relative rounded-md shadow-sm">
								<div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
									<i class="fas fa-envelope text-gray-400"></i>
								</div>
								<input type="email" id="email" name="email" 
									class="block w-full pl-10 border-gray-300 rounded-md focus:ring-secondary focus:border-secondary" 
									placeholder="you@example.com" required>
							</div>
							<p id="emailError" class="mt-1 text-sm text-red-600 hidden"></p>
						</div>
					</div>
					
					<div>
						<label for="address" class="block text-sm font-medium text-gray-700">Address</label>
						<div class="mt-1 relative rounded-md shadow-sm">
							<div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
								<i class="fas fa-home text-gray-400"></i>
							</div>
							<textarea id="address" name="address" rows="3"
								class="block w-full pl-10 border-gray-300 rounded-md focus:ring-secondary focus:border-secondary" 
								placeholder="Your complete address" required></textarea>
						</div>
						<p id="addressError" class="mt-1 text-sm text-red-600 hidden"></p>
					</div>
					
					<div class="grid grid-cols-1 gap-y-6 gap-x-4 sm:grid-cols-2">
						<div>
							<label for="mobile" class="block text-sm font-medium text-gray-700">Mobile Number</label>
							<div class="mt-1 relative rounded-md shadow-sm">
								<div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
									<i class="fas fa-phone text-gray-400"></i>
								</div>
								<input type="tel" id="mobile" name="mobile" 
									class="block w-full pl-10 border-gray-300 rounded-md focus:ring-secondary focus:border-secondary" 
									placeholder="10-digit mobile number" required>
							</div>
							<p id="mobileError" class="mt-1 text-sm text-red-600 hidden"></p>
						</div>
						
						<div>
							<label for="pincode" class="block text-sm font-medium text-gray-700">PIN Code</label>
							<div class="mt-1 relative rounded-md shadow-sm">
								<div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
									<i class="fas fa-map-marker-alt text-gray-400"></i>
								</div>
								<input type="text" id="pincode" name="pincode" 
									class="block w-full pl-10 border-gray-300 rounded-md focus:ring-secondary focus:border-secondary" 
									placeholder="6-digit PIN code" required>
							</div>
							<p id="pincodeError" class="mt-1 text-sm text-red-600 hidden"></p>
						</div>
					</div>
					
					<div class="grid grid-cols-1 gap-y-6 gap-x-4 sm:grid-cols-2">
						<div>
							<label for="password" class="block text-sm font-medium text-gray-700">Password</label>
							<div class="mt-1 relative rounded-md shadow-sm">
								<div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
									<i class="fas fa-lock text-gray-400"></i>
								</div>
								<div class="flex">
									<input type="password" id="password" name="password" 
										class="block w-full pl-10 border-gray-300 rounded-md focus:ring-secondary focus:border-secondary" 
										placeholder="••••••••" required>
									<button type="button" id="togglePassword" class="absolute inset-y-0 right-0 pr-3 flex items-center">
										<i class="fas fa-eye text-gray-400 hover:text-gray-600"></i>
									</button>
								</div>
							</div>
							<p id="passwordError" class="mt-1 text-sm text-red-600 hidden"></p>
						</div>
						
						<div>
							<label for="confirmPassword" class="block text-sm font-medium text-gray-700">Confirm Password</label>
							<div class="mt-1 relative rounded-md shadow-sm">
								<div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
									<i class="fas fa-lock text-gray-400"></i>
								</div>
								<div class="flex">
									<input type="password" id="confirmPassword" name="confirmPassword" 
										class="block w-full pl-10 border-gray-300 rounded-md focus:ring-secondary focus:border-secondary" 
										placeholder="••••••••" required>
									<button type="button" id="toggleConfirmPassword" class="absolute inset-y-0 right-0 pr-3 flex items-center">
										<i class="fas fa-eye text-gray-400 hover:text-gray-600"></i>
									</button>
								</div>
							</div>
							<p id="confirmPasswordError" class="mt-1 text-sm text-red-600 hidden"></p>
						</div>
					</div>
					
					<div class="flex items-center justify-between space-x-4">
						<button type="reset" 
							class="flex-1 py-2 px-4 border border-transparent rounded-md shadow-sm text-sm font-medium text-white bg-red-600 hover:bg-red-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-red-500 transition-colors duration-200">
							<i class="fas fa-undo mr-2"></i> Reset
						</button>
						<button type="submit" 
							class="flex-1 py-2 px-4 border border-transparent rounded-md shadow-sm text-sm font-medium text-white bg-secondary hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-secondary transition-colors duration-200">
							<i class="fas fa-user-plus mr-2"></i> Register
						</button>
					</div>
					
					<div class="text-center mt-6">
						<p class="text-sm text-gray-600">Already have an account? 
							<a href="login.jsp" class="font-medium text-secondary hover:text-green-700 transition-colors duration-200">Sign in here</a>
						</p>
					</div>
				</form>
			</div>
		</div>
	</div>

	<%@ include file="footer.html"%>
	
	<script>
		// Client-side form validation
		function validateForm() {
			let isValid = true;
			const nameField = document.getElementById('username');
			const emailField = document.getElementById('email');
			const mobileField = document.getElementById('mobile');
			const pincodeField = document.getElementById('pincode');
			const passwordField = document.getElementById('password');
			const confirmPasswordField = document.getElementById('confirmPassword');
			
			// Reset error messages
			document.querySelectorAll('.text-red-600').forEach(el => {
				el.classList.add('hidden');
				el.textContent = '';
			});
			
			// Name validation - at least 3 characters
			if (nameField.value.trim().length < 3) {
				document.getElementById('nameError').textContent = 'Name must be at least 3 characters';
				document.getElementById('nameError').classList.remove('hidden');
				isValid = false;
			}
			
			// Email validation
			const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
			if (!emailPattern.test(emailField.value)) {
				document.getElementById('emailError').textContent = 'Please enter a valid email address';
				document.getElementById('emailError').classList.remove('hidden');
				isValid = false;
			}
			
			// Mobile validation - 10 digits
			const mobilePattern = /^\d{10}$/;
			if (!mobilePattern.test(mobileField.value)) {
				document.getElementById('mobileError').textContent = 'Mobile number must be 10 digits';
				document.getElementById('mobileError').classList.remove('hidden');
				isValid = false;
			}
			
			// Pincode validation - 6 digits
			const pincodePattern = /^\d{6}$/;
			if (!pincodePattern.test(pincodeField.value)) {
				document.getElementById('pincodeError').textContent = 'PIN code must be 6 digits';
				document.getElementById('pincodeError').classList.remove('hidden');
				isValid = false;
			}
			
			// Password validation - at least 6 characters
			if (passwordField.value.length < 6) {
				document.getElementById('passwordError').textContent = 'Password must be at least 6 characters';
				document.getElementById('passwordError').classList.remove('hidden');
				isValid = false;
			}
			
			// Confirm password validation
			if (passwordField.value !== confirmPasswordField.value) {
				document.getElementById('confirmPasswordError').textContent = 'Passwords do not match';
				document.getElementById('confirmPasswordError').classList.remove('hidden');
				isValid = false;
			}
			
			return isValid;
		}
		
		// Password toggle functionality
		const togglePassword = document.getElementById('togglePassword');
		const toggleConfirmPassword = document.getElementById('toggleConfirmPassword');
		const password = document.getElementById('password');
		const confirmPassword = document.getElementById('confirmPassword');
		
		togglePassword.addEventListener('click', function() {
			// Toggle the type attribute
			const type = password.getAttribute('type') === 'password' ? 'text' : 'password';
			password.setAttribute('type', type);
			
			// Toggle the icon
			this.querySelector('i').classList.toggle('fa-eye');
			this.querySelector('i').classList.toggle('fa-eye-slash');
		});
		
		toggleConfirmPassword.addEventListener('click', function() {
			// Toggle the type attribute
			const type = confirmPassword.getAttribute('type') === 'password' ? 'text' : 'password';
			confirmPassword.setAttribute('type', type);
			
			// Toggle the icon
			this.querySelector('i').classList.toggle('fa-eye');
			this.querySelector('i').classList.toggle('fa-eye-slash');
		});
		
		// Add event listeners for real-time validation for all fields
		const nameField = document.getElementById('username');
		const emailField = document.getElementById('email');
		const addressField = document.getElementById('address');
		const mobileField = document.getElementById('mobile');
		const pincodeField = document.getElementById('pincode');
		
		// Name validation
		nameField.addEventListener('input', function() {
			if (this.value.trim().length > 0 && this.value.trim().length < 3) {
				document.getElementById('nameError').textContent = 'Name must be at least 3 characters';
				document.getElementById('nameError').classList.remove('hidden');
			} else {
				document.getElementById('nameError').classList.add('hidden');
			}
		});
		
		// Email validation
		emailField.addEventListener('input', function() {
			const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
			if (this.value && !emailPattern.test(this.value)) {
				document.getElementById('emailError').textContent = 'Please enter a valid email address';
				document.getElementById('emailError').classList.remove('hidden');
			} else {
				document.getElementById('emailError').classList.add('hidden');
			}
		});
		
		// Address validation
		addressField.addEventListener('input', function() {
			if (this.value.trim().length > 0 && this.value.trim().length < 10) {
				document.getElementById('addressError').textContent = 'Please enter a complete address';
				document.getElementById('addressError').classList.remove('hidden');
			} else {
				document.getElementById('addressError').classList.add('hidden');
			}
		});
		
		// Mobile validation
		mobileField.addEventListener('input', function() {
			const mobilePattern = /^\d{10}$/;
			if (this.value && !mobilePattern.test(this.value)) {
				document.getElementById('mobileError').textContent = 'Mobile number must be 10 digits';
				document.getElementById('mobileError').classList.remove('hidden');
			} else {
				document.getElementById('mobileError').classList.add('hidden');
			}
		});
		
		// Pincode validation
		pincodeField.addEventListener('input', function() {
			const pincodePattern = /^\d{6}$/;
			if (this.value && !pincodePattern.test(this.value)) {
				document.getElementById('pincodeError').textContent = 'PIN code must be 6 digits';
				document.getElementById('pincodeError').classList.remove('hidden');
			} else {
				document.getElementById('pincodeError').classList.add('hidden');
			}
		});
		
		// Password validation
		password.addEventListener('input', function() {
			if (confirmPassword.value) {
				if (this.value !== confirmPassword.value) {
					document.getElementById('confirmPasswordError').textContent = 'Passwords do not match';
					document.getElementById('confirmPasswordError').classList.remove('hidden');
				} else {
					document.getElementById('confirmPasswordError').classList.add('hidden');
				}
			}
			
			// Password strength validation
			if (this.value.length > 0 && this.value.length < 6) {
				document.getElementById('passwordError').textContent = 'Password must be at least 6 characters';
				document.getElementById('passwordError').classList.remove('hidden');
			} else {
				document.getElementById('passwordError').classList.add('hidden');
			}
		});
		
		// Confirm password validation
		confirmPassword.addEventListener('input', function() {
			if (this.value !== password.value) {
				document.getElementById('confirmPasswordError').textContent = 'Passwords do not match';
				document.getElementById('confirmPasswordError').classList.remove('hidden');
			} else {
				document.getElementById('confirmPasswordError').classList.add('hidden');
			}
		});
	</script>
</body>
</html>