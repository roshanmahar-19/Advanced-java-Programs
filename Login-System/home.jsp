<%// program 2.3 %>>
<%@ page import="java.time.*, java.util.*" %>
<%@ page contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8" %>
<%
// Check if session exists without creating a new one
HttpSession sess = request.getSession(false);
if (sess == null || sess.getAttribute("username") == null) {
response.sendRedirect("login.jsp?err=2");
return;
}
String role = (String) sess.getAttribute("role");
String loginAt = (String) sess.getAttribute("loginTime");
// Increment visit metrics tracking counter
Integer visits = (Integer) sess.getAttribute("visits");
if (visits == null) {
visits = 0;
}
visits++;
sess.setAttribute("visits", visits);
%>
<!DOCTYPE html>
<html>
<head>
<title>Home</title>
<style>
body {
font-family: Arial, sans-serif;
max-width: 720px;
margin: 40px auto;
padding: 20px;
}
a.button {
display: inline-block;
padding: 8px 12px;
border: 1px solid #333;
border-radius: 6px;
text-decoration: none;
color: #333;
background: #eee;
}
a.button:hover {
background: #ddd;
}
</style>
</head>
<body>
<h2>Welcome, <%= sess.getAttribute("username") %>!</h2>
<p><b>Role:</b> <%= role %></p>
<p><b>Logged in at:</b> <%= loginAt %></p>
<p><b>This page visited this session:</b> <b><%= visits %></b>
times</p>
<p><a class="button" href="logout.jsp">Logout</a></p>
</body>
</html>