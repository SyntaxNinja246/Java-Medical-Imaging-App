import java.sql.*;

public class InspectTable {
    public static void main(String[] args) {
        if (args.length == 0)
            return;
        String table = args[0];
        String url = "jdbc:mysql://localhost:3306/radflow_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
        try (Connection conn = DriverManager.getConnection(url, "root", "")) {
            ResultSet rs = conn.getMetaData().getColumns(null, null, table, null);
            System.out.print("Columns for " + table + ": ");
            while (rs.next()) {
                System.out.println(" - " + rs.getString("COLUMN_NAME"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
