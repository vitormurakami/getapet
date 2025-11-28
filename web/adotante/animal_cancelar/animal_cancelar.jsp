<%-- 
    Document   : animal_cancelar
    Created on : 25 de nov. de 2025, 20:43:12
    Author     : Vitor Hideo Murakami e Caio Rodrigues

    JSP para cancelar uma solicitação de adoção
--%>

<%@page import="model.DAO.AdocaoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Desistir adoção</title>
        <link href="style.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>

        <%
            //Resgatando valores dos parâmetros
            String animalNome = request.getParameter("animalNome");
            int animalId = Integer.parseInt(request.getParameter("animalId"));
            int ongId = Integer.parseInt(request.getParameter("ongId"));
            int adotanteId = Integer.parseInt(request.getParameter("adotanteId"));
            int adocaoId = Integer.parseInt(request.getParameter("adocaoId"));

            AdocaoDAO adocaoDao = new AdocaoDAO();
            //Remove registro de solicitação
            boolean resultAdocao = adocaoDao.desistirAdocao(adocaoId, animalNome, animalId, ongId, adotanteId);
            
            //Exibindo mensagem de acordo com resultado da operação
            if (resultAdocao == true) { 
        %>
        <div class="display-adocao">
            <div class="box">
                <h1>Solicitação de adoção cancelada!</h1>
                <a href="../animais_listar/animais_listar.jsp" class="btn">Voltar ao início</a>
            </div>
        </div>
        <%
            }else {
        %>
        <div class="display-adocao">
            <div class="box">
                <h1 class="h1-erro">Ocorreu um erro!</h1>
                <p class="p-erro"> Não foi possível cancelar sua solicitação. Tente novamente mais tarde.</p>
                <a href="../animais_listar/animais_listar.jsp" class="btn erro-btn">Voltar ao início</a>
            </div>
        </div>
        <%
            }
        %>
    </body>
</html>
