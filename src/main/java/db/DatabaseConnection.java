package db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class DatabaseConnection {

    private DatabaseConnection() {
    }

    public static Connection getConnection() throws SQLException {

        String url = System.getenv("SCHOOLBUS_DB_URL");
        String username = System.getenv("SCHOOLBUS_DB_USER");
        String password = System.getenv("SCHOOLBUS_DB_PASSWORD");

        if (url == null || username == null || password == null) {
            throw new SQLException(
                "Database environment variables are not configured."
            );
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL JDBC Driver not found.", e);
        }

        return DriverManager.getConnection(url, username, password);
    }
}
