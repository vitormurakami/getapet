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
import model.Animal;

/**
 *
 * @author Vitor
 */
public class AnimalDAO {
    public boolean adotarAnimal(int animalId) throws ClassNotFoundException{
        Connection conn = null;
        
        try {
            conn = ConectaBanco.conectar(); //Criando conexão com o banco
            Statement stmt = conn.createStatement(); //Instanciando statemant
            String sql = "UPDATE getapet.animal SET status='ADOTADO' WHERE id=" + animalId;//Criando instrução sql
            int linhasAfetadas = stmt.executeUpdate(sql);
            conn.close(); // Fechando conexão
            
            if(linhasAfetadas > 0){
                return true;
            }else { 
                return false;
            }
            
        } catch (SQLException ex) {
            return false;
        }
    }
    
    public Animal consultarAnimalPorId(int animalId) throws ClassNotFoundException{
        Connection conn = null;
        
        try{
            conn = ConectaBanco.conectar(); //Criando conexão com o banco
            Statement stmt = conn.createStatement(); //Instanciando statemant
            String sql = "SELECT id, nome, descricao, porte, comportamento, especie, peso, raca, status FROM getapet.animal where id = " + animalId;//Criando instrução sql
            
            ResultSet rs = stmt.executeQuery(sql); //Executando instrução sql

            if(rs.next()){
                //Criando objeto animal para cada registro
                Animal animal = new Animal();
                animal.setId(Integer.parseInt(rs.getString("id")));
                animal.setNome(rs.getString("nome"));
                animal.setDescricao(rs.getString("descricao"));
                animal.setPorte(rs.getString("porte"));
                animal.setComportamento(rs.getString("comportamento"));
                animal.setEspecie(rs.getString("especie"));
                animal.setPeso(rs.getString("peso"));
                animal.setRaca(rs.getString("raca"));
                animal.setStatus(rs.getString("status"));
                conn.close(); // Fechando conexão
                return animal;
            }else{
                conn.close(); // Fechando conexão
                return null;
            }
            
        }catch(SQLException ex){
            System.out.println("Erro SQL: " + ex); 
            return null;
        }
        
    }
    
    
    //Método que retorna a lista de todos os animais disponíveis para adoção
    public List<Animal> listar() throws ClassNotFoundException{
        List animais = new ArrayList();
        Connection conn = null;
        try{
            conn = ConectaBanco.conectar(); //Criando conexão com o banco
            Statement stmt = conn.createStatement(); //Instanciando statemant
            String sql = "SELECT id, nome, descricao, porte, comportamento, especie, peso, raca, status FROM getapet.animal where status = 'DISPONIVEL';";//Criando instrução sql
            ResultSet rs = stmt.executeQuery(sql); //Executando instrução sql
            
            int nmr_registros = 0; //Contador de registros
            while (rs.next()){
                //Criando objeto animal para cada registro
                Animal animal = new Animal();
                animal.setId(Integer.parseInt(rs.getString("id")));
                animal.setNome(rs.getString("nome"));
                animal.setDescricao(rs.getString("descricao"));
                animal.setPorte(rs.getString("porte"));
                animal.setComportamento(rs.getString("comportamento"));
                animal.setEspecie(rs.getString("especie"));
                animal.setPeso(rs.getString("peso"));
                animal.setRaca(rs.getString("raca"));
                animal.setStatus(rs.getString("status"));
                animais.add(animal); //Adicionando objeto na lista
                nmr_registros++; //incrementando contador
            }

            conn.close(); // Fechando conexão

            if(nmr_registros == 0){
                return null;
            }else {
                return animais;
            }
        }catch(SQLException ex){
            System.out.println("Erro SQL: " + ex); 
            return null;
        }
    }
}
