import java.net.*;
import java.io.*;
import java.time.LocalDateTime;

public class MyClient {
    public static void main(String[] args) throws Exception {
        String host = "localhost";
        int port = 5000;
        
        Socket s = new Socket(host, port);
        
        DataOutputStream dos = new DataOutputStream(s.getOutputStream());
        dos.writeUTF("Hello Server! This is the client.");
        
        System.out.println("Message sent successfully!");
        System.out.println("Server Port: " + port);
        System.out.println("Date and Time: " + LocalDateTime.now());
        
        dos.close();
        s.close();
    }
}