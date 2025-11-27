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
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import model.Adocao;

/**
 *
 * @author Vitor Hideo Murakami e Caio Rodrigues
 */
public class AdocaoDAO {

    public boolean aplicarAdocao(String animalNome, int animalId, int ongId, int adotanteId, String adotanteNome, String adotanteTelefone) throws ClassNotFoundException { //
        Connection conn = null;
        try {
            conn = ConectaBanco.conectar(); //Chamando método para criar conexão
            Statement stmt = conn.createStatement(); // Criando variável Statement para trabalhar comandos sql

            Date date = new Date();
            Timestamp ts = new Timestamp(date.getTime());

            //Criando comando sql
            String sql = "INSERT INTO getapet.adocao_lancamento (ani_nome, ani_id, ong_id, ado_id, ado_nome, ado_telefone , data, status) VALUES (" + "'" + animalNome + "'" + "," + animalId + "," + ongId + "," + adotanteId + "," + "'" + adotanteNome + "'" + "," + "'" + adotanteTelefone + "'" + "," + "'" + ts + "'" + ",'EM ANALISE')";
            System.out.println("SQL - " + sql);
            stmt.executeUpdate(sql); //Executa comando sql
            conn.close();
        } catch (SQLException ex) {
            System.out.println("Erro SQL: " + ex);
            return false;
        }
        return true;
    }

    public boolean desistirAdocao(int adocaoId, String animalNome, int animalId, int ongId, int adotanteId) throws ClassNotFoundException { //
        Connection conn = null;
        try {
            conn = ConectaBanco.conectar(); //Chamando método para criar conexão
            Statement stmt = conn.createStatement(); // Criando variável Statement para trabalhar comandos sql

            Date date = new Date();
            Timestamp ts = new Timestamp(date.getTime());

            //Criando comando sql
            //String sql = "INSERT INTO getapet.adocao_lancamento (ani_nome, ani_id, ado_id, ong_id, data, status) VALUES ("+"'"+ animalNome+"'"+ "," + animalId + "," + ongId + "," + adotanteId + "," + "'" + ts + "'" + ",'CANCELADO')";
            String sql = "DELETE FROM getapet.adocao_lancamento WHERE id = " + adocaoId + ";";
            System.out.println("SQL - " + sql);
            stmt.executeUpdate(sql); //Executa comando sql
            conn.close();
        } catch (SQLException ex) {
            System.out.println("Erro SQL: " + ex);
            return false;
        }
        return true;
    }

    public boolean animalAdotado(int adocaoId, int animalId) throws ClassNotFoundException { //
        Connection conn = null;
        try {
            conn = ConectaBanco.conectar(); //Chamando método para criar conexão
            Statement stmt = conn.createStatement(); // Criando variável Statement para trabalhar comandos sql

            Date date = new Date();
            Timestamp ts = new Timestamp(date.getTime());
            
            String sqlSetAdotado = "UPDATE getapet.adocao_lancamento SET status = 'ADOTADO' WHERE id = " + adocaoId;
            
            System.out.println("SQL1 " + sqlSetAdotado);
            
            String sqlSetNegado = "UPDATE getapet.adocao_lancamento SET status = 'NEGADO' WHERE ani_id = " + animalId + " AND id != " + adocaoId;
            
            System.out.println("SQL2 " + sqlSetNegado);
            stmt.executeUpdate(sqlSetAdotado); //Executa comando sql
            stmt.executeUpdate(sqlSetNegado); //Executa comando sql
            conn.close();
        } catch (SQLException ex) {
            System.out.println("Erro SQL: " + ex);
            return false;
        }
        return true;
    }

    public Adocao consultarAdocaoPorId(int adocaoId) throws ClassNotFoundException {
        Connection conn = null;

        try {
            conn = ConectaBanco.conectar();

            Statement stmt = conn.createStatement();

            String sql = "SELECT * FROM getapet.adocao_lancamento WHERE id = " + adocaoId + ";";
            ResultSet rs = stmt.executeQuery(sql);

            if (rs.next()) { // <<--- NECESSÁRIO
                Adocao adocao = new Adocao();
                adocao.setId(rs.getInt("id"));
                adocao.setAnimalNome(rs.getString("ani_nome"));
                adocao.setAnimalId(rs.getInt("ani_id"));
                adocao.setAdotanteId(rs.getInt("ado_id"));
                adocao.setOngId(rs.getInt("ong_id"));
                adocao.setData(rs.getString("data"));
                adocao.setStatus(rs.getString("status"));

                conn.close();
                return adocao;
            }

            conn.close();
            return null;

        } catch (SQLException ex) {
            System.out.println("Erro SQL: " + ex);
            return null;
        }
    }

    public List<Adocao> consultarAdocoesPorAdotante() throws ClassNotFoundException {
        Connection conn = null;
        List<Adocao> lista = new ArrayList<>();

        try {
            conn = ConectaBanco.conectar();

            Statement stmt = conn.createStatement();

            String sql = "SELECT a.id, a.ani_id, ani.nome AS ani_nome, a.ado_id, a.ong_id, a.data, a.status FROM adocao_lancamento a JOIN (SELECT ani_id, MAX(data) AS max_data FROM adocao_lancamento GROUP BY ani_id) ult ON a.ani_id = ult.ani_id AND a.data = ult.max_data JOIN animal ani ON ani.id = a.ani_id ORDER BY a.data DESC;";
            ResultSet rs = stmt.executeQuery(sql);

            while (rs.next()) {
                Adocao adocao = new Adocao();
                adocao.setId(rs.getInt("id"));
                adocao.setAnimalNome(rs.getString("ani_nome"));
                adocao.setAnimalId(rs.getInt("ani_id"));
                adocao.setAdotanteId(rs.getInt("ado_id"));
                adocao.setOngId(rs.getInt("ong_id"));
                adocao.setData(rs.getString("data"));
                adocao.setStatus(rs.getString("status"));

                lista.add(adocao);
            }

            conn.close();
            return lista;

        } catch (SQLException ex) {
            System.out.println("Erro SQL: " + ex);
            return null;
        }
    }

    public List<Adocao> listarSolicitacoesPorAnimal(int animalId) throws ClassNotFoundException {
        Connection conn = null;
        List<Adocao> lista = new ArrayList<>();

        try {
            conn = ConectaBanco.conectar();

            Statement stmt = conn.createStatement();

            String sql = "SELECT * FROM getapet.adocao_lancamento WHERE ani_id = " + animalId + " AND status = 'EM ANALISE'";
            ResultSet rs = stmt.executeQuery(sql);

            while (rs.next()) {
                Adocao adocao = new Adocao();
                adocao.setId(rs.getInt("id"));
                adocao.setAnimalNome(rs.getString("ani_nome"));
                adocao.setAnimalId(rs.getInt("ani_id"));
                adocao.setAdotanteId(rs.getInt("ado_id"));
                adocao.setOngId(rs.getInt("ong_id"));
                adocao.setData(rs.getString("data"));
                adocao.setStatus(rs.getString("status"));
                adocao.setAdotanteNome(rs.getString("ado_nome"));
                adocao.setAdotanteTelefone(rs.getString("ado_telefone"));

                lista.add(adocao);
            }

            conn.close();
            return lista;

        } catch (SQLException ex) {
            System.out.println("Erro SQL: " + ex);
            return null;
        }
    }
}
