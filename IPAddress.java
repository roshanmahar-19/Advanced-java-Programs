// program 8 B
import java.net.InetAddress;
import java.util.Scanner;

class IPAddress {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Enter website URL: ");
        String website = sc.nextLine();
        
        try {
            InetAddress ip = InetAddress.getByName(website);
            System.out.println("IP Address of " + website + " is: " + ip.getHostAddress());
        } catch (Exception e) {
            System.out.println("Unable to find IP address.");
        }
        
        sc.close();
    }
}
