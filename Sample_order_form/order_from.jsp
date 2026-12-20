<%//program 1.1 %>>
<%@ page language="java" contentType="text/html;
charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Sample Order Form</title>
<style>
body {
font-family: Arial, sans-serif;
background: #f4f4f4;
}
.container {
width: 400px;
margin: 50px auto;
padding: 20px;
background: #fff;
border-radius: 8px;
box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
box-sizing: border-box;
}
h2 {
text-align: center;
color: #333;
}
label {
display: block;
margin-top: 10px;
}
input[type="text"], input[type="number"] {
width: 100%;
padding: 8px;
margin-top: 5px;
box-sizing: border-box;
}
input[type="submit"] {
margin-top: 15px;
padding: 10px;
width: 100%;
background: #28a745;
border: none;
color: white;
font-size: 16px;
cursor: pointer;
}
input[type="submit"]:hover {
background: #218838;
}
</style>
</head>
<body>
<div class="container">
<h2>Order Form</h2>
<form action="orderResult.jsp" method="post">
<label for="item">Item Name:</label>
<input type="text" name="item" required>
<label for="price">Price (Per Item):</label>
<input type="number" step="0.01" name="price" required>
<label for="quantity">Quantity:</label>
<input type="number" name="quantity" required>
<input type="submit" value="Calculate Total">
</form>
</div>
</body>
</html>
