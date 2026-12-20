<%// program 1.2 %>>
<%@ page language="java" contentType="text/html;
charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Order Result</title>
<style>
body {
font-family: Arial, sans-serif;
background: #f4f4f4;
}
.result-box {
width: 400px;
margin: 50px auto;
padding: 20px;
background: #fff;
border-radius: 8px;
box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}
h2 {
text-align: center;
color: #333;
}
p {
font-size: 16px;
line-height: 1.6;
}
</style>
</head>
<body>
<div class="result-box">
<h2>Order Summary</h2>
<%
// Fetching parameters sent from the form
String item = request.getParameter("item");
double price =
Double.parseDouble(request.getParameter("price"));
int quantity =
Integer.parseInt(request.getParameter("quantity"));
// Calculating the total price
double total = price * quantity;
%>
<p><b>Item:</b> <%= item %></p>
<p><b>Price per item:</b> $<%= price %></p>
<p><b>Quantity:</b> <%= quantity %></p>
<p><b>Total Price:</b> $<%= total %></p>
</div>
</body>
</html>