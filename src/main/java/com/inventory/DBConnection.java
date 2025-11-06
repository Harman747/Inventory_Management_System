package com.inventory;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/inventory_system?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
                "root",
                "Harman@5056"   // <-- your MySQL password
            );
        } catch (Exception e) {
            throw new RuntimeException("DB connect failed", e);
        }
    }
}
