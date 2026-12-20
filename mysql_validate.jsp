<%// program 4 %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%// MySQL Database Configuration
String dbUrl = "jdbc:mysql://localhost:3306/user_db";
String dbUser = "root"; // Default MySQL username
String dbPass = "student";     // Change this to your actual MySQL password

String emailInput = request.getParameter("email");
String statusMessage = null;
String statusClass = "";

if (request.getMethod().equalsIgnoreCase("POST")) {
    if (emailInput == null || emailInput.trim().isEmpty()) {
        statusMessage = "Please enter an email address to validate.";
        statusClass = "error";
        } else {
            emailInput = emailInput.trim();
            Connection conn = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            
            try {
                // Load Modern MySQL Driver Class
                Class.forName("com.mysql.cj.jdbc.Driver");
                
                // Connect to MySQL Server
                conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);
                
                // Parameterized SQL query to prevent SQL Injection
                String sql = "SELECT fullname FROM users WHERE email_address = ?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, emailInput);
                rs = pstmt.executeQuery();
                if (rs.next()) {
                    String name = rs.getString("fullname");
                    statusMessage = "✔ <strong>Email Verified!</strong> This account belongs to <strong>" + name + "</strong>.";
                    statusClass = "success";
                } else {
                    statusMessage = "❌ <strong>Access Denied:</strong> This email address does not exist in our MySQL database.";
                    statusClass = "error";
                }
            } catch (ClassNotFoundException e) {
                statusMessage = "<strong>Driver Error:</strong> Missing MySQL Connector JAR file in WEB-INF/lib. (" + e.getMessage() + ")";
                statusClass = "error";
            } catch (SQLException e) {
                statusMessage = "<strong>Database Error:</strong> " + e.getMessage();
                statusClass = "error";
            } finally {
                // Securely close database components to prevent memory leaks
                if (rs != null) try { rs.close(); } catch(SQLException e){}
                if (pstmt != null) try { pstmt.close(); } catch(SQLException e){}
                if (conn != null) try { conn.close(); } catch(SQLException e){}
            }
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MySQL Email Lookup</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 50px 20px;
        }
        .card {
            max-width: 480px;
            margin: 0 auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        h2 {
            margin-top: 0;
            color: #2c3e50;
            font-size: 22px;
            border-bottom: 2px solid #ecf0f1;
            padding-bottom: 12px;
        }
        label {
            display: block;
            margin-top: 15px;
            font-weight: 600;
            color: #34495e;
            font-size: 14px;
        }
        input[type="email"] {
            width: 100%;
            padding: 12px;
            margin-top: 6px;
            border: 1px solid #bdc3c7;
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 15px;
        }
        input[type="email"]:focus {
            border-color: #3498db;
            outline: none;
        }
        .btn {
            width: 100%;
            padding: 12px;
            margin-top: 20px;
            background-color: #2c3e50;
            border: none;
            color: white;
            font-size: 15px;
            font-weight: bold;
            border-radius: 6px;
            cursor: pointer;
            transition: 0.2s;
        }
        .btn:hover {
            background-color: #34495e;
        }
        .alert {
            margin-top: 22px;
            padding: 14px;
            border-radius: 6px;
            font-size: 14px;
            line-height: 1.4;
        }
        .success {
            background-color: #d4edda;
            border: 1px solid #c3e6cb;
            color: #155724;
        }
        .error {
            background-color: #f8d7da;
            border: 1px solid #f5c6cb;
            color: #721c24;
        }
    </style>
</head>
<body>
    <div class="card">
        <h2>Email Validator</h2>
        <form method="POST" action="mysql_validate.jsp">
            <label for="email">Enter Registered Email</label>
            <input type="email" id="email" name="email" placeholder="user@domain.com" value="<%= emailInput != null ? emailInput : "" %>" required>
            <button type="submit" class="btn">Verify Account</button>
        </form>

        <% if (statusMessage != null) { %>
            <div class="alert <%= statusClass %>">
                <%= statusMessage %>
            </div>
        <% } %>
    </div>
</body>
</html>
      