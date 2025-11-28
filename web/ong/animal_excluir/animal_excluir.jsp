<%-- 
    Document   : animal_excluir
    Created on : 23 de nov. de 2025, 21:02:28
    Author     : Vitor Hideo Muakami e Caio Rodrigues

    JSP para excluir um animal
--%>

<%@page import="model.DAO.AnimalDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Excluir animal</title>
        <link href="style.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>
        <%
            AnimalDAO animalDao = new AnimalDAO();
            //Excluindo animal da base de dados
            boolean result = animalDao.excluirAnimal(Integer.parseInt(request.getParameter("animalId")));
            if(result == true){ //Se a exclusão der certo, exiba a mensagem abaixo
        %>
            <div class="display">
                <div class="box">
                    <h1>Sucesso!</h1>
                    <p>O animal foi excluído com sucesso.</p>
                    <a href="../animais_listar/animais_listar.jsp" class="btn">Voltar à lista</a>
                </div>
            </div>
        <%
            }else{ //Se a exclusão der errado, exiba a mensagem abaixo
        %>
            <div class="display">
                <div class="box">
                    <h1>Erro!</h1>
                    <p>Ocorreu um erro na exclusão.</p>
                    <a href="../animais_listar/animais_listar.jsp" class="btn">Voltar à lista</a>
                </div>
            </div>
        <%
            }
        %>
    </body>
</html>
