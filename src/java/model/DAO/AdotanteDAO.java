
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

    //Método para cadastrar novo adotante
    public boolean cadastrar(Adotante adotante) throws ClassNotFoundException {
        Connection conn = null;
        try {
            conn = ConectaBanco.conectar(); //Chamando método para criar conexão
            Statement stmt = conn.createStatement(); // Criando variável Statement para trabalhar comandos sql

            String sql = "INSERT INTO getapet.adotante(nome, email, senha, telefone) VALUES('" + adotante.getNome()
                    + "', '" + adotante.getEmail() + "', " + "'" + adotante.getSenha() + "', '" + adotante.getTelefone() + "')";
            stmt.executeUpdate(sql); //Executa comando sql
            conn.close();
        } catch (SQLException ex) {
            System.out.println("Erro SQL: " + ex);
            return false;
        }
        return true;
    }

    //Método para alterar dados de um adotante
    public boolean alterar(Adotante adotante) throws ClassNotFoundException {
        Connection conn = null;
        try {
            conn = ConectaBanco.conectar();
            Statement stmt = conn.createStatement();

            String sql = "UPDATE adotante set nome='" + adotante.getNome() + "', email='" + adotante.getEmail() + "', telefone='" + adotante.getTelefone() + "', senha='" + adotante.getSenha() + "' WHERE id = 1";
            stmt.executeUpdate(sql);
            conn.close();
        } catch (SQLException ex) {
            System.out.println("Erro SQL: " + ex);
            return false;
        }
        return true;
    }
    
    //Método para consultar dados de um adotante
    public Adotante consultarIdAdotante(int adotanteId) throws ClassNotFoundException {
        Connection conn = null;

        try {
            conn = ConectaBanco.conectar(); //Criando conexão com o banco
            Statement stmt = conn.createStatement(); //Instanciando statement
            String sql = "SELECT nome, email, telefone, senha FROM getapet.adotante WHERE id= '1'"; //trabalhando fixo com o adotante 1

            ResultSet rs = stmt.executeQuery(sql); //Executando instrução sql

            if (rs.next()) {
                Adotante adotante = new Adotante();
                adotante.setNome(rs.getString("nome"));
                adotante.setEmail(rs.getString("email"));
                adotante.setTelefone(rs.getString("telefone"));
                adotante.setSenha(rs.getString("senha"));
                conn.close(); // Fechando conexão
                return adotante;
            }
        } catch (SQLException ex) {
            System.out.println("Erro SQL: " + ex);
        }
        return null;
    }
}