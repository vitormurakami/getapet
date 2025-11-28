/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.DAO;

import Config.ConectaBanco;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import model.Animal;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

/**
 *
 * @author Vitor
 */
public class AnimalDAO {

    //Método para consultar dados de um animal
    public Animal consultarAnimalPorId(int animalId) throws ClassNotFoundException {
        Connection conn = null;

        try {
            conn = ConectaBanco.conectar(); //Criando conexão com o banco
            Statement stmt = conn.createStatement(); //Instanciando statemant
            String sql = "SELECT id, nome, descricao, porte, raca, comportamento, especie, peso, status FROM getapet.animal where id = " + animalId;//Criando instrução sql

            ResultSet rs = stmt.executeQuery(sql); //Executando instrução sql

            if (rs.next()) {
                //Criando objeto animal para cada registro
                Animal animal = new Animal();
                animal.setId(Integer.parseInt(rs.getString("id")));
                animal.setNome(rs.getString("nome"));
                animal.setDescricao(rs.getString("descricao"));
                animal.setPorte(rs.getString("porte"));
                animal.setRaca(rs.getString("raca"));
                animal.setComportamento(rs.getString("comportamento"));
                animal.setEspecie(rs.getString("especie"));
                animal.setPeso(Double.parseDouble(rs.getString("peso")));
                animal.setStatus(rs.getString("status"));
                conn.close(); // Fechando conexão
                return animal;
            } else {
                conn.close(); // Fechando conexão
                return null;
            }

        } catch (SQLException ex) {
            System.out.println("Erro SQL: " + ex);
            return null;
        }

    }

    //Método que retorna a lista de todos os animais disponíveis para adoção
    public List<Animal> listar() throws ClassNotFoundException {
        List animais = new ArrayList();
        Connection conn = null;
        try {
            conn = ConectaBanco.conectar(); //Criando conexão com o banco
            Statement stmt = conn.createStatement(); //Instanciando statemant
            String sql = "SELECT id, nome, descricao, porte, comportamento, especie, peso, status FROM getapet.animal where status = 'DISPONIVEL';";
            ResultSet rs = stmt.executeQuery(sql); //Executando instrução sql

            int nmr_registros = 0; //Contador de registros
            while (rs.next()) {
                //Criando objeto animal para cada registro
                Animal animal = new Animal();
                animal.setId(Integer.parseInt(rs.getString("id")));
                animal.setNome(rs.getString("nome"));
                animal.setDescricao(rs.getString("descricao"));
                animal.setPorte(rs.getString("porte"));
                animal.setComportamento(rs.getString("comportamento"));
                animal.setEspecie(rs.getString("especie"));
                animal.setPeso(Double.parseDouble(rs.getString("peso")));
                animal.setStatus(rs.getString("status"));
                animais.add(animal); //Adicionando objeto na lista
                nmr_registros++; //incrementando contador
            }

            conn.close(); // Fechando conexão

            if (nmr_registros == 0) {
                return null;
            } else {
                return animais;
            }
        } catch (SQLException ex) {
            System.out.println("Erro SQL: " + ex);
            return null;
        }
    }

    //Método para excluir um animal
    public boolean excluirAnimal(int animalId) throws ClassNotFoundException {
        Connection conn = null;

        try {
            conn = ConectaBanco.conectar(); //Criando conexão com o banco
            Statement stmt = conn.createStatement(); //Instanciando statemant
            String sql = "DELETE FROM getapet.animal where id = " + animalId;//Criando instrução sql

            int result = stmt.executeUpdate(sql); //Executando instrução sql
            conn.close(); // Fechando conexão
            if (result == 1) {
                return true;
            } else {    
                return false;
            }

        } catch (SQLException ex) {
            System.out.println("Erro SQL: " + ex);
            return false;
        }
    }
    
    //Método para atualizar status de um animal para ADOTADO
    public boolean animalAdotado (int animalId) throws ClassNotFoundException {
        Connection conn = null;

        try {
            conn = ConectaBanco.conectar(); //Criando conexão com o banco
            Statement stmt = conn.createStatement(); //Instanciando statemant
            String sql = "UPDATE getapet.animal SET status='ADOTADO' where id = " + animalId;

            int result = stmt.executeUpdate(sql); //Executando instrução sql
            conn.close(); // Fechando conexão
            if (result == 1) {
                return true;
            } else {    
                return false;
            }

        } catch (SQLException ex) {
            System.out.println("Erro SQL: " + ex);
            return false;
        }
    }
    
    //Método para cadastrar um novo animal
    public boolean cadastrar(Animal animal) throws ClassNotFoundException{
        Connection conn = null;

        try {
            conn = ConectaBanco.conectar(); //Criando conexão com o banco
            Statement stmt = conn.createStatement(); //Instanciando statemant
            String sql = "INSERT INTO getapet.animal (ong_id, nome, descricao, porte, raca, comportamento, especie, peso, status) VALUES( ?, ?, ?, ?, ?, ?, ?, ?, ?);";
            
            PreparedStatement ps = conn.prepareStatement(sql);
            
            ps.setInt(1, animal.getOngId());
            ps.setString(2, animal.getNome());
            ps.setString(3, animal.getDescricao());
            ps.setString(4, animal.getPorte());
            ps.setString(5, animal.getRaca());
            ps.setString(6, animal.getComportamento());
            ps.setString(7, animal.getEspecie());
            ps.setDouble(8, animal.getPeso());
            ps.setString(9, animal.getStatus());

            int result = ps.executeUpdate();
            conn.close(); // Fechando conexão
            if (result == 1) {
                return true;
            } else {    
                return false;
            }

        } catch (SQLException ex) {
            System.out.println("Erro SQL: " + ex);
            return false;
        }
    }
}
