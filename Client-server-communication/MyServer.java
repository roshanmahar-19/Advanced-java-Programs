import java.net.*;
import java.io.*;
import java.time.LocalDateTime;

public class MyServer {
    public static void main(String[] args) throws Exception {
        int port = 5000;
        ServerSocket ss = new ServerSocket(port);
        
        System.out.println("Server started...");
        System.out.println("Port Number: " + port);
        System.out.println("Date and Time: " + LocalDateTime.now());
        System.out.println("Waiting for client...");
        
        Socket s = ss.accept();
        System.out.println("Client connected!");
        System.out.println("Client IP: " + s.getInetAddress().getHostAddress());
        
        DataInputStream dis = new DataInputStream(s.getInputStream());
        String msg = dis.readUTF();
        
        System.out.println("Message: " + msg);
        System.out.println("Received at: " + LocalDateTime.now());
        
        dis.close();
        s.close();
        ss.close();
    }
}
