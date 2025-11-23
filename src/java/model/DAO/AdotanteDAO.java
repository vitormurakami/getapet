/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.DAO;

import Config.ConectaBanco;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import model.Adotante;

/**
 *
 * @author Vitor Hideo Murakami e Caio Rodrigues
 * Data 18/11/2025
 */
public class AdotanteDAO {
    public boolean cadastrar(Adotante adotante) throws ClassNotFoundException {
        Connection conn = null;
        try{
            conn = ConectaBanco.conectar(); //Chamando método para criar conexão
            Statement stmt = conn.createStatement(); // Criando variável Statement para trabalhar comandos sql
            
            //Criando comando sql
            String sql = "INSERT INTO getapet.adotante(nome, email, senha, telefone) VALUES('" + adotante.getNome() 
                    + "', '" + adotante.getSenha()+ "', " + "'" + adotante.getSenha()+ "', '" + adotante.getTelefone()+ "')";
            stmt.executeUpdate(sql); //Executa comando sql
            conn.close();
        }catch(SQLException ex){
            System.out.println("Erro SQL: " + ex);
            return false;
        }
        return true;
    }
}
