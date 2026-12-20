<%@ page import="java.sql.*" %>
<%
request.setCharacterEncoding("UTF-8");
String message = "";
boolean success = false;
String name = request.getParameter("name");
String email = request.getParameter("email");
String phone = request.getParameter("phone");
String course = request.getParameter("course");
String address = request.getParameter("address");
String dob = request.getParameter("dob");

if ("POST".equalsIgnoreCase(request.getMethod())) {
    if (name != null && !name.trim().isEmpty()
        && email != null && !email.trim().isEmpty()
        && phone != null && !phone.trim().isEmpty()
        && course != null && !course.trim().isEmpty()
        && address != null && !address.trim().isEmpty()
        && dob != null && !dob.trim().isEmpty()) {
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/admissiondb", "root", "");
            
            String sql = "INSERT INTO admission (full_name, email, phone, course, address, dob) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, name.trim());
            ps.setString(2, email.trim());
            ps.setString(3, phone.trim());
            ps.setString(4, course);
            ps.setString(5, address.trim());
            ps.setDate(6, java.sql.Date.valueOf(dob));
            
            int rows = ps.executeUpdate();
            if (rows > 0) {
                success = true;
                message = "Admission details inserted successfully!";
            }
            ps.close();
            con.close();
        } catch (Exception e) {
            message = "Error: " + e.getMessage();
        }
    } else {
        message = "Please fill in all the fields.";
    }
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Student Admission Form</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef2f7;
            margin: 0;
            padding: 30px;
        }
        .container {
            background: white;
            max-width: 500px;
            margin: auto;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px #ccc;
        }
        h2 {
            text-align: center;
            color: #234b78;
        }
        label {
            display: block;
            margin-top: 10px;
            font-weight: bold;
        }
        input, select, textarea {
            width: 100%;
            padding: 9px;
            margin-top: 6px;
            box-sizing: border-box;
            border: 1px solid #bbb;
            border-radius: 5px;
        }
        textarea {
            height: 70px;
        }
        .buttons {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }
        input[type=submit], input[type=reset] {
            cursor: pointer;
            border: none;
            color: white;
            padding: 11px;
            font-weight: bold;
        }
        input[type=submit] {
            background: #2463a6;
        }
        input[type=reset] {
            background: #777;
        }
        .message {
            text-align: center;
            color: green;
            font-weight: bold;
            margin-top: 15px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            border: 1px solid #ccc;
            padding: 9px;
            text-align: left;
            overflow-wrap: anywhere;
        }
        th {
            background: #e5edf7;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Student Admission Form</h2>
    <form method="post" action="Admission.jsp">
        <label>Full Name</label>
        <input type="text" name="name" required>
        
        <label>Email</label>
        <input type="email" name="email" required>
        
        <label>Phone Number</label>
        <input type="tel" name="phone" required>
        
        <label>Course Applying For</label>
        <select name="course" required>
            <option value="">Select Course</option>
            <option value="BCA">BCA</option>
            <option value="BCOM">BCOM</option>
            <option value="BA">BA</option>
            <option value="BBA">BBA</option>
        </select>
        
        <label>Address</label>
        <textarea name="address" required></textarea>
        
        <label>Date of Birth</label>
        <input type="date" name="dob" required>
        
        <div class="buttons">
            <input type="submit" value="Submit">
            <input type="reset" value="Reset">
        </div>
    </form>

    <% if (!message.isEmpty()) { %>
        <p class="message"><%= message %></p>
    <% } %>

    <% if (success) { %>
        <h2>Inserted Admission Details</h2>
        <table>
            <tr><th>Full Name</th><td><%= name %></td></tr>
            <tr><th>Email</th><td><%= email %></td></tr>
            <tr><th>Phone Number</th><td><%= phone %></td></tr>
            <tr><th>Course</th><td><%= course %></td></tr>
            <tr><th>Address</th><td><%= address %></td></tr>
            <tr><th>Date of Birth</th><td><%= dob %></td></tr>
        </table>
    <% } %>
</div>
</body>
</html>
