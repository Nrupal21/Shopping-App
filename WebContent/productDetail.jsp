<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${product.prodName} - Product Details</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <style>
        .product-detail {
            margin-top: 30px;
            margin-bottom: 50px;
        }
        .product-image {
            max-width: 100%;
            height: auto;
            border-radius: 8px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }
        .product-info {
            padding: 20px;
        }
        .product-title {
            font-size: 2rem;
            margin-bottom: 15px;
            color: #333;
        }
        .product-price {
            font-size: 1.8rem;
            color: #e74c3c;
            font-weight: bold;
            margin: 15px 0;
        }
        .product-description {
            margin: 20px 0;
            line-height: 1.6;
            color: #555;
        }
        .btn-add-to-cart {
            background-color: #3498db;
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 4px;
            font-size: 1.1rem;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .btn-add-to-cart:hover {
            background-color: #2980b9;
        }
        .back-to-shop {
            display: inline-block;
            margin-top: 20px;
            color: #3498db;
            text-decoration: none;
        }
        .back-to-shop:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <jsp:include page="header.jsp" />

    <!-- Main Content -->
    <div class="container product-detail">
        <div class="row">
            <!-- Product Image -->
            <div class="col-md-6">
                <img src="ShowImage?pid=${product.prodId}" alt="${product.prodName}" class="product-image img-fluid">
            </div>
            
            <!-- Product Info -->
            <div class="col-md-6">
                <div class="product-info">
                    <h1 class="product-title">${product.prodName}</h1>
                    <div class="product-category">
                        <span class="badge bg-secondary">${product.prodType}</span>
                    </div>
                    <div class="product-price">$${product.prodPrice}</div>
                    
                    <div class="product-stock mb-3">
                        <c:choose>
                            <c:when test="${product.prodQuantity > 0}">
                                <span class="text-success">In Stock (${product.prodQuantity} available)</span>
                            </c:when>
                            <c:otherwise>
                                <span class="text-danger">Out of Stock</span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    
                    <div class="product-description">
                        <h5>Description:</h5>
                        <p>${product.prodInfo}</p>
                    </div>
                    
                    <c:if test="${product.prodQuantity > 0}">
                        <form action="AddtoCart" method="get">
                            <input type="hidden" name="pid" value="${product.prodId}">
                            <div class="mb-3">
                                <label for="quantity" class="form-label">Quantity:</label>
                                <input type="number" class="form-control" id="quantity" name="pqty" 
                                       value="1" min="1" max="${product.prodQuantity}" style="width: 100px;">
                            </div>
                            <button type="submit" class="btn btn-primary btn-lg">
                                <i class="bi bi-cart-plus"></i> Add to Cart
                            </button>
                        </form>
                    </c:if>
                    
                    <a href="index.jsp" class="back-to-shop">
                        <i class="bi bi-arrow-left"></i> Back to Shop
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <jsp:include page="footer.jsp" />

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // Show login message if redirected from add to cart
        const urlParams = new URLSearchParams(window.location.search);
        const message = urlParams.get('message');
        if (message) {
            alert(message);
        }
    </script>
</body>
</html>
