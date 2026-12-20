<%// program 2.1 %>>
<%@ page contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Login</title>
<style>
body {
font-family: Arial, sans-serif;
max-width: 420px;
margin: 60px auto;
padding: 20px;
}
input {
padding: 8px;
margin: 6px 0;
width: 100%;
box-sizing: border-box;
}
button {
padding: 10px;
width: 100%;
background: rgb(255, 128, 0);
color: #fff;
border: none;
cursor: pointer;
margin-top: 10px;
}
button:hover {
background: rgb(255, 128, 64);
}
.msg {
color: #ff0000;
font-weight: bold;
}
</style>
</head>
<body>
<h2>Login</h2>
<%
String err = request.getParameter("err");
if ("1".equals(err)) {
%>
<p class="msg">Invalid username or password.</p>
<%
} else if ("2".equals(err)) {
%>
<p class="msg">Please login to continue.</p>
<%
}
%>
<form action="auth.jsp" method="post">
<label>Username</label>
<input type="text" name="username" required>
<label>Password</label>
<input type="password" name="password" required>
<button type="submit">Sign In</button>
</form>
</body>
</html>