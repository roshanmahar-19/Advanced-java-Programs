<%// program 2.2 %>>
<%@ page import="java.time.*, java.util.*" %>
<%@ page contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8" %>
<%
/* Simple hardcoded users for demo. Replace with DB lookup in
production.*/
Map<String, String> users = new HashMap<>();
users.put("admin", "admin123");
users.put("user", "user123");
String u = request.getParameter("username");
String p = request.getParameter("password");
if (u != null && p != null && p.equals(users.get(u))) {
// Create/get session and store user info
HttpSession sess = request.getSession(true);
sess.setAttribute("username", u);
sess.setAttribute("role", "admin".equals(u) ? "ADMIN" : "USER");
sess.setAttribute("loginTime", LocalDateTime.now().toString());
// Optional: simple visit counter per session
sess.setAttribute("visits", 0);
/* Optional: set session timeout (15 minutes converted to
seconds)*/
sess.setMaxInactiveInterval(15 * 60);
// Redirect to protected dashboard home
response.sendRedirect("home.jsp");
} else {
// Invalid credentials -> back to login page with error flag
response.sendRedirect("login.jsp?err=1");
}
%>