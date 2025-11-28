package model;

import java.util.Date;

/**
 *
 * @author Vitor Hideo Murakami e Caio Rodrigues
 * Data 18/11/2025
 */
public class Adocao {
    private int id;
    private String animalNome;
    private String adotanteNome;
    private String adotanteTelefone;
    private int animalId;
    private int ongId;
    private int adotanteId;
    private String data;
    private String status;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getOngId() {
        return ongId;
    }

    public void setOngId(int ongId) {
        this.ongId = ongId;
    }

    public int getAdotanteId() {
        return adotanteId;
    }

    public void setAdotanteId(int adotanteId) {
        this.adotanteId = adotanteId;
    }

    public String getData() {
        return data;
    }

    public void setData(String data) {
        this.data = data;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public int getAnimalId() {
        return animalId;
    }

    public void setAnimalId(int animalId) {
        this.animalId = animalId;
    }

    public String getAnimalNome() {
        return animalNome;
    }

    public void setAnimalNome(String animalNome) {
        this.animalNome = animalNome;
    }

    public String getAdotanteNome() {
        return adotanteNome;
    }

    public void setAdotanteNome(String adotanteNome) {
        this.adotanteNome = adotanteNome;
    }

    public String getAdotanteTelefone() {
        return adotanteTelefone;
    }

    public void setAdotanteTelefone(String adotanteTelefone) {
        this.adotanteTelefone = adotanteTelefone;
    }   
}
