package Utils;

import java.sql.*;
import java.util.ResourceBundle;

public class DBUtil {
    private static ResourceBundle bundle=ResourceBundle.getBundle("Resource/jdbc");
    private static final String DRIVER= bundle.getString("DRIVER");
    private static final String URL=bundle.getString("URL");
    private static final String USER_NAME=bundle.getString("USER_NAME");
    private static final String PWD=bundle.getString("PWD");
    static {
        try {
            Class.forName(DRIVER);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }
    public static Connection getConnect(){
        Connection connection= null;
        try {
            connection = DriverManager.getConnection(URL,USER_NAME,PWD);
            return connection;
        } catch (SQLException e) {
           e.printStackTrace();
        }
        return null;
    }
    public static void connClose(Connection conn){
        if (conn!=null){
            try {
                conn.close();
            } catch (SQLException e) {
                throw new RuntimeException(e);
            }
        }
    }
    public static void statClose(Statement stat){
        if (stat!=null){
            try {
                stat.close();
            } catch (SQLException e) {
                throw new RuntimeException(e);
            }
        }
    }
    public static void rsClose(ResultSet rs){
        if (rs!=null){
            try {
                rs.close();
            } catch (SQLException e) {
                throw new RuntimeException(e);
            }
        }
    }
}
