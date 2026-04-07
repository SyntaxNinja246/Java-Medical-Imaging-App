import java.sql.*;

public class InspectSchema {
    public static void main(String[] args) {
        String url = "jdbc:mysql://localhost:3306/radflow_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
        String user = "root";
        String password = "";

        try (Connection conn = DriverManager.getConnection(url, user, password)) {
            DatabaseMetaData metaData = conn.getMetaData();
            String[] tables = { "studies", "patients", "users" };
            for (String table : tables) {
                StringBuilder sb = new StringBuilder();
                try (ResultSet rs = metaData.getColumns(null, null, table, null)) {
                    while (rs.next()) {
                        sb.append(rs.getString("COLUMN_NAME")).append(", ");
                    }
                }
                System.out.println("COLUMNS for " + table + ": " + sb.toString());
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
