import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
     public class ClinicConnection {
        public static void main(String[] args) {
    String url = "jdbc:oracle:thin:@//localhost:1521/XEPDB1";
        String username = "clinic_user";
      char[] password = System.console()
            .readPassword("Enter database password: ");
        try {
 Class.forName("oracle.jdbc.OracleDriver");
            try (Connection conn = DriverManager.getConnection(
                    url, username, new String(password))) {
                System.out.println("Connection successful!");
                System.out.println("Healthcare Clinic Management System");
                System.out.println("Connected to Oracle Database");
       Statement stmt = conn.createStatement();
       ResultSet rs = stmt.executeQuery(
                    "SELECT USER FROM DUAL");
         if (rs.next()) {
                    System.out.println("Database User: "
                        + rs.getString(1));
                }
                rs.close();
                stmt.close();
            }
      } catch (Exception e) {
            System.out.println("Connection failed!");
            e.printStackTrace();
        }
    }
}
