// program 7
import java.sql.*;
import java.util.Scanner;

public class Main { 
	public static void main(String[] args)  
	{         String url = "jdbc:mysql://localhost:3306/phonebook"; 
	// DB name 
	String user = "root"; 
	// MySQL username      
	String password = "student";  // MySQL password (empty by default in XAMPP)     
	Scanner sc = new Scanner(System.in);         
	System.out.print("Enter name: ");   
	String nameInput = sc.nextLine(); 
	
	 try{
		 Class.forName("com.mysql.cj.jdbc.Driver");
		 Connection con = DriverManager.getConnection(url, user, password); 
		 PreparedStatement stmt = con.prepareStatement(  
				 "SELECT phone FROM contacts WHERE name = ?");
		 stmt.setString(1, nameInput);
		 ResultSet rs = stmt.executeQuery();
		 if (rs.next())  
		 {                 System.out.println(  
				 "Phone number: " + rs.getString("phone"));   
		 } 
		 else
		 {     
			 System.out.println("Name not found in database");    
			 }     
		 rs.close(); 
		 stmt.close(); 
		 con.close();
		 }  
	 catch (Exception e)  
	 {        
		 e.printStackTrace();
		 }    
	 } 
	}



