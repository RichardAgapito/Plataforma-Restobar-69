package DAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class conexion {

    private static final String URL = "jdbc:sqlserver://localhost\\SQLEXPRESS:1433;databaseName=restobarDB;encrypt=true;trustServerCertificate=true;";
    private static final String USUARIO = "sa";
    private static final String CONTRASENA = "1234";
    private static final String DRIVER = "com.microsoft.sqlserver.jdbc.SQLServerDriver";

    public static Connection obtenerConexion() {
        Connection cnx = null;
        try {
            Class.forName(DRIVER);
            cnx = DriverManager.getConnection(URL, USUARIO, CONTRASENA);
        } catch (ClassNotFoundException e) {
            System.err.println("Error FATAL: No se encontró el driver JDBC de SQL Server.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.err.println("Error al intentar conectar a la base de datos.");
            e.printStackTrace();
        }
        return cnx;
    }
}
