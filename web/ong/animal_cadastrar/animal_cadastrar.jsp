<%-- 
    Document   : animal_cadastrar
    Created on : 24 de nov. de 2025, 00:43:56
    Author     : Vitor
--%>

<%@page import="model.Animal"%>
<%@page import="model.DAO.AnimalDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
            AnimalDAO animalDao = new AnimalDAO();
            Animal animal = new Animal();

            animal.setNome(request.getParameter("nome"));
            animal.setDescricao(request.getParameter("descricao"));
            animal.setPorte(request.getParameter("porte"));
            animal.setComportamento(request.getParameter("comportamento"));
            animal.setEspecie(request.getParameter("especie"));
            //animal.setPeso(Double.parseDouble("peso"));
            animal.setStatus("DISPONIVEL");

            String pesoStr = request.getParameter("peso");
            if (pesoStr != null && !pesoStr.trim().isEmpty()) {
                animal.setPeso(Double.parseDouble(pesoStr));
            } else {
                animal.setPeso(0.0);
            }

            boolean result = animalDao.cadastrar(animal);
            if (result == true) {
        %>
        <div class="display">
            <div class="box">
                <h1>Sucesso!</h1>
                <p>Animal cadastrado com sucesso.</p>
                <a href="../animais_listar/animais_listar.jsp" class="btn">Voltar à lista</a>
            </div>
        </div>
        <%
        } else {
        %>
        <div class="display">
            <div class="box">
                <h1>Erro!</h1>
                <p>Ocorreu um erro ao cadastrar</p>
                <a href="../animais_listar/animais_listar.jsp" class="btn">Voltar à lista</a>
            </div>
        </div>
        <%
            }
        %>
    </body>
</html>
