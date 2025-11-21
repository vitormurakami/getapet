package Config;

import java.sql.*;

/**
 *
 * @author 
 * Vitor Hideo Murakami
 * Caio Rodrigues
 * 
 * Data: 16/11/2025
 */
public class ConectaBanco {
    public static Connection conectar() throws ClassNotFoundException {
        //Abre conexão
        Connection conn = null;
        try{
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/getapet","root","123456"); 
        }catch(SQLException ex){
            System.out.println("Erro - SQL: " + ex);
        }
        return conn;
    }
}
