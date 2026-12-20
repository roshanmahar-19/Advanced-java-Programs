// program 8 
import java.sql.*;

public class JDBCExample {
    public static void main(String[] args) {
        // For XAMPP default
        String url = "jdbc:mysql://localhost:3306/testdb?useSSL=false&serverTimezone=UTC";
        String username = "root";
        String password = "student"; // Empty for XAMPP unless you set one

        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            // 1. Load JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // 2. Connect to database
            conn = DriverManager.getConnection(url, username, password);
            System.out.println("Connected!");

            // -------------------------------------------------
            // 3. INSERT - First Employee
            // -------------------------------------------------
            String insertSQL = "INSERT INTO employees (name, salary) VALUES (?, ?)";
            pstmt = conn.prepareStatement(insertSQL);
            pstmt.setString(1, "John Doe");
            pstmt.setDouble(2, 2.50000);
            int inserted = pstmt.executeUpdate();
            System.out.println("Rows inserted: " + inserted);
            pstmt.close();

            // -------------------------------------------------
            // 4. INSERT - Second Employee
            // -------------------------------------------------
            pstmt = conn.prepareStatement(insertSQL);
            pstmt.setString(1, "Jane Smith");
            pstmt.setDouble(2, 2.55000);
            inserted = pstmt.executeUpdate();
            System.out.println("Rows inserted: " + inserted);
            pstmt.close();

            // -------------------------------------------------
            // 5. Display employees after INSERT
            // -------------------------------------------------
            System.out.println("\nAfter INSERT:");
            printEmployees(conn);

            // -------------------------------------------------
            // 6. UPDATE - First Employee
            // -------------------------------------------------
            String updateSQL = "UPDATE employees SET salary = ? WHERE name = ?";
            pstmt = conn.prepareStatement(updateSQL);
            pstmt.setDouble(1, 1.65000);
            pstmt.setString(2, "John Doe");
            int updated = pstmt.executeUpdate();
            System.out.println("\nRows updated: " + updated);
            pstmt.close();

            // -------------------------------------------------
            // 7. UPDATE - Second Employee
            // -------------------------------------------------
            pstmt = conn.prepareStatement(updateSQL);
            pstmt.setDouble(1, 1.70000);
            pstmt.setString(2, "Jane Smith");
            updated = pstmt.executeUpdate();
            System.out.println("Rows updated: " + updated);
            pstmt.close();

            // -------------------------------------------------
            // 8. Display employees after UPDATE
            // -------------------------------------------------
            System.out.println("\nAfter UPDATE:");
            printEmployees(conn);

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            // Close PreparedStatement
            try {
                if (pstmt != null) {
                    pstmt.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
            // Close Connection
            try {
                if (conn != null) {
                    conn.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    // ---------------------------------------------------------
    // Method to display all employees
    // ---------------------------------------------------------
    private static void printEmployees(Connection conn) {
        String sql = "SELECT id, name, salary FROM employees";
        try (PreparedStatement pstmt = conn.prepareStatement(sql); 
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                double salary = rs.getDouble("salary");
                System.out.println(id + " " + name + " " + salary);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
