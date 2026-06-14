package utils;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBUtil {
    // change DB, user, pass to your values
    private static final String URL = "jdbc:mysql://localhost:3306/bup_transport_system2?serverTimezone=UTC&zeroDateTimeBehavior=CONVERT_TO_NULL";
    private static final String USER = "root";
    private static final String PASS = "ict10";

    public static Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASS);
    }
}

