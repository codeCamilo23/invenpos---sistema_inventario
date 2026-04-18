
package conexion;

import java.sql.Connection;        // ❌ Tenías jakarta.jms.Connection (incorrecto)
import java.sql.DriverManager;
public class Conexion {

    public static final String username = "root";
    public static final String password = "pumba";
    public static final String database = "invenpos";
    public static final String url = "jdbc:mysql://localhost:3306/" + database;

    public static Connection getConnection() {
        Connection cn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            cn = DriverManager.getConnection(url, username, password);
            System.out.println("Conexion establecida");

        }catch(Exception ex){
            ex.printStackTrace();
        }
        return cn;
    }

}
