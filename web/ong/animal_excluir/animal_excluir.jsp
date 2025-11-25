<%-- 
    Document   : animal_excluir
    Created on : 23 de nov. de 2025, 21:02:28
    Author     : Vitor
--%>

<%@page import="model.DAO.AnimalDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link href="style.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>
        <%
            AnimalDAO animalDao = new AnimalDAO();
            boolean result = animalDao.excluirAnimal(Integer.parseInt(request.getParameter("animalId")));
            if(result == true){
        %>
            <div class="display">
                <div class="box">
                    <h1>Sucesso!</h1>
                    <p>O animal foi excluído com sucesso.</p>
                    <a href="../animais_listar/animais_listar.jsp" class="btn">Voltar à lista</a>
                </div>
            </div>
        <%
            }else{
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
