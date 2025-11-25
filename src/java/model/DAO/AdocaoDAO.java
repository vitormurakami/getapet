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

    public boolean aplicarAdocao(String animalNome, int animalId, int ongId, int adotanteId) throws ClassNotFoundException { //
        Connection conn = null;
        try {
            conn = ConectaBanco.conectar(); //Chamando método para criar conexão
            Statement stmt = conn.createStatement(); // Criando variável Statement para trabalhar comandos sql

            Date date = new Date();
            Timestamp ts = new Timestamp(date.getTime());

            //Criando comando sql
            String sql = "INSERT INTO getapet.adocao_lancamento (ani_nome, ani_id, ado_id, ong_id, data, status) VALUES ("+"'"+ animalNome+"'"+ "," + animalId + "," + ongId + "," + adotanteId + "," + "'" + ts + "'" + ",'EM ANALISE')";
            System.out.println("SQL - " + sql);
            stmt.executeUpdate(sql); //Executa comando sql
            conn.close();
        } catch (SQLException ex) {
            System.out.println("Erro SQL: " + ex);
            return false;
        }
        return true;
    }

    public List<Adocao> consultarAdocoes() throws ClassNotFoundException {
        Connection conn = null;
        List<Adocao> lista = new ArrayList<>();

        try {
            conn = ConectaBanco.conectar();

            Statement stmt = conn.createStatement();
            String sql = "SELECT id, ani_nome, ani_id, ado_id, ong_id, `data`, status FROM getapet.adocao_lancamento;";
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
}
