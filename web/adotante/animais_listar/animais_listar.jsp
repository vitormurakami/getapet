<%-- 
    Document   : animais_listar
    Created on : 16 de nov. de 2025, 16:43:16
    Author     : Vitor Hideo Murakami e Caio Rodrigues

    JSP listar animais disponíveis para adoção
--%>

<%@page import="model.DAO.AnimalDAO"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.Animal"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Animais</title>
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <header>
            <nav class="menu">
                <a href="../adotante_consultar_adocoes/adotante_consultar_adocoes.jsp" class="btn">Minhas adoções</a>
                <a href="../adotante_consultar_dados/adotante_consultar_dados.jsp" class="btn">Meus Dados</a>
            </nav>
        </header>
        <%
            List<Animal> animais = new ArrayList();

            AnimalDAO animalDAO = new AnimalDAO();
            animais = animalDAO.listar(); //Buscando lista de animais

            if (animais == null || animais.isEmpty()) { 
                out.println("Nenhum animal encontrado"); //Exibe a mensagem caso a lista estiver vazia
            } else {
                for (int i = 0; i < animais.size(); i++) {
        %>

        <div class="display-animal">
            <div class="info-animal">
                <img class="imagem-animal">
                <div class="descricao-animal">
                    <h1><%= animais.get(i).getNome()%></h1>
                    <p><%= animais.get(i).getDescricao()%></p>
                </div>
            </div>
            <div class="botao-adotar">
                <button onclick="window.location.href = '../animal_perfil/animal_perfil.jsp?animalId=<%=animais.get(i).getId()%>'">SAIBA MAIS!</button>
            </div>
        </div>  
        <%
                }
            }
        %>
    </body>
</html>
