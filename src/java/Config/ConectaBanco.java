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
    //Método para abrir conexão com o banco de dados
    public static Connection conectar() throws ClassNotFoundException {
        
        Connection conn = null;
        try{
            //Carregando driver Mysql
            Class.forName("com.mysql.jdbc.Driver");
            // Estabelecendo conexão com o banco usando as credenciais
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/getapet","root","123456"); 
        }catch(SQLException ex){
            System.out.println("Erro - SQL: " + ex);
        }
        //retorna conexão
        return conn;
    }
}
