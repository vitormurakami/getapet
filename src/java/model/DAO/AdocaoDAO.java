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
 * Data 18/11/2025
 */
public class AdocaoDAO {

    //Método para cadastrar solicitação de adoção
    public boolean aplicarAdocao(String animalNome, int animalId, int ongId, int adotanteId, String adotanteNome, String adotanteTelefone) throws ClassNotFoundException {
        Connection conn = null;
        try {
            conn = ConectaBanco.conectar(); //Chamando método para criar conexão
            Statement stmt = conn.createStatement(); // Criando variável Statement para trabalhar comandos sql

            Date date = new Date();
            Timestamp ts = new Timestamp(date.getTime());

            //Criando comando sql para inserir solicitação do adoção na tabela de lançamento
            String sql = "INSERT INTO getapet.adocao_lancamento (ani_nome, ani_id, ong_id, ado_id, ado_nome, ado_telefone , data, status) VALUES (" + "'" + animalNome + "'" + "," + animalId + "," + ongId + "," + adotanteId + "," + "'" + adotanteNome + "'" + "," + "'" + adotanteTelefone + "'" + "," + "'" + ts + "'" + ",'EM ANALISE')";
            
            stmt.executeUpdate(sql); //Executa comando sql
            conn.close();
        } catch (SQLException ex) {
            System.out.println("Erro SQL: " + ex);
            return false;
        }
        return true;
    }

    //Método para cancelar solicitação de adoção
    public boolean desistirAdocao(int adocaoId, String animalNome, int animalId, int ongId, int adotanteId) throws ClassNotFoundException {
        Connection conn = null;
        try {
            conn = ConectaBanco.conectar(); //Chamando método para criar conexão
            Statement stmt = conn.createStatement(); // Criando variável Statement para trabalhar comandos sql

            Date date = new Date();
            Timestamp ts = new Timestamp(date.getTime());

            //montando instrução sql para excluir solicitação de adoção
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

    //Método para confirmar e finalizar a solicitação de adoção
    public boolean animalAdotado(int adocaoId, int animalId) throws ClassNotFoundException { //
        Connection conn = null;
        try {
            conn = ConectaBanco.conectar(); //Chamando método para criar conexão
            Statement stmt = conn.createStatement(); // Criando variável Statement para trabalhar comandos sql

            Date date = new Date();
            Timestamp ts = new Timestamp(date.getTime());
            
            //Montando instrução sql para aprovar a solicitação de adoção, atualizando o status para ADOTADO
            String sqlSetAdotado = "UPDATE getapet.adocao_lancamento SET status = 'ADOTADO' WHERE id = " + adocaoId;
            
            //Montando instrução sql para negar as outras solicitações de adoção do animal adotado, atualizando o status para NEGADO
            String sqlSetNegado = "UPDATE getapet.adocao_lancamento SET status = 'NEGADO' WHERE ani_id = " + animalId + " AND id != " + adocaoId;
            
            stmt.executeUpdate(sqlSetAdotado); //Executa comando sqlSetAdotado
            stmt.executeUpdate(sqlSetNegado); //Executa comando sqlSetNegado
            conn.close();
        } catch (SQLException ex) {
            System.out.println("Erro SQL: " + ex);
            return false;
        }
        return true;
    }

    //Método para consultar solicitação de adoção
    public Adocao consultarAdocaoPorId(int adocaoId) throws ClassNotFoundException {
        Connection conn = null;

        try {
            conn = ConectaBanco.conectar();

            Statement stmt = conn.createStatement();

            //Montando instrução sql para selecionar adoção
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

    //Método para consultar lista de solicitações por adotante
    public List<Adocao> consultarAdocoesPorAdotante() throws ClassNotFoundException {
        Connection conn = null;
        List<Adocao> lista = new ArrayList<>();

        try {
            conn = ConectaBanco.conectar();

            Statement stmt = conn.createStatement();

            //Montando instrução sql que retorna o lançamento mais recente de adoção de cada animal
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

    //Método para listar as solicitações de adoção por animal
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
