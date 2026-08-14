import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class SQLServerConnectionExample {
    public static void main(String[] args) {
        String url = "jdbc:sqlserver://localhost:1433;databaseName=DBFinal;integratedSecurity=true;";

        try {
            System.out.println("Start...\n");
            Connection connection = DriverManager.getConnection(url);
            System.out.println("Success!");

            // 进行其他数据库操作...

            connection.close();
        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("Failed!");
        }
    }
}
