<%-- 
    Document   : animais_listar
    Created on : 16 de nov. de 2025, 16:43:16
    Author     : Vitor Hideo Murakami e Caio Rodrigues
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
        <title>Lista de animais</title>
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <header>
            <nav class="menu">
                <a href="../animal_cadastrar/index.html" class="btn">Cadastrar animal</a>
                <a href="" class="btn">Meus dados</a>
            </nav>
        </header>

        <div class="container">
            <h1>Animais da ONG</h1>

            <div class="main">
                <%
                    List<Animal> animais = new ArrayList<>();
                    AnimalDAO animalDAO = new AnimalDAO();
                    animais = animalDAO.listar();

                    if (animais == null || animais.isEmpty()) {
                %>
                <p>Nenhum animal encontrado</p>
                <%
                    } else {
                %>
                <div class="animal-item header">
                    <p class="animal-nome"><strong>Nome</strong></p>
                    <p class="animal-status"><strong>Status</strong></p>
                    <p class="animal-action"><strong>Ação</strong></p>
                </div>

                <% 
                    for (int i = 0; i < animais.size(); i++) {
                %>
                    <div class="animal-item">
                        <input type="text" value="<%=animais.get(i).getNome()%>" readonly>
                        <input type="text" value="<%=animais.get(i).getStatus()%>" readonly>
                        <button class="btn-del" onclick="window.location.href = '../animal_excluir/animal_excluir.jsp?animalId=<%=animais.get(i).getId()%>'">Excluir</button>
                    </div>
                <% 
                    } 
                %>
                <% 
                    }
                %>
            </div>
        </div>
    </body>
</html>
