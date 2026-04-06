<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Class Loader Test</title>
</head>
<body>
    <h1>Class Loader Test</h1>
    
    <h2>Attempting to load classes:</h2>
    <ul>
    <%
        String[] classesToTest = {
            "com.shashi.beans.ProductBean",
            "com.shashi.service.impl.ProductServiceImpl",
            "com.shashi.service.impl.CartServiceImpl",
            "com.shashi.service.ProductService",
            "com.shashi.service.CartService"
        };
        
        for(String className : classesToTest) {
            try {
                Class.forName(className);
                out.println("<li style='color:green'>" + className + " - Successfully loaded</li>");
            } catch(ClassNotFoundException e) {
                out.println("<li style='color:red'>" + className + " - Not found: " + e.getMessage() + "</li>");
            }
        }
    %>
    </ul>
    
    <h2>ClassLoader Information:</h2>
    <p>Current ClassLoader: <%= this.getClass().getClassLoader().getClass().getName() %></p>
    
    <h2>Class Path:</h2>
    <pre>
    <%= System.getProperty("java.class.path") %>
    </pre>
</body>
</html>
