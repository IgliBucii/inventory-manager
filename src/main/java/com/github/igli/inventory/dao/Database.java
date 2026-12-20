package com.github.igli.inventory.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

public class Database {
    public static Connection connect() throws SQLException {
         Connection c = DriverManager.getConnection("jdbc:sqlite:inventory.db");
        try(Statement s = c.createStatement()) {
            s.execute("PRAGMA foreign_keys=ON;");

        }
        return c;
    }
    public static void main(String[] args) throws SQLException {
        try (Connection c = connect()) {
            System.out.println("Connected: " + !c.isClosed());
        }
    }
}
