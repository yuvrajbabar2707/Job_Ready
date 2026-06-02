package com.jobportal.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static Connection connection = null;

    public static Connection getConnection() throws SQLException, ClassNotFoundException {
        if (connection == null || connection.isClosed()) {
            // Load the driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // JDBC URL for MySQL 8+
            String url = "jdbc:mysql://localhost:3306/jobportal?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
            
            // Replace 'root' and 'your_password' with your MySQL credentials
            connection = DriverManager.getConnection(url, "root", "Divya@2004");
        }
        return connection;
    }
}
