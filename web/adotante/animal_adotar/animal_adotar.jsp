<%-- 
    Document   : animal_adotar
    Created on : 18 de nov. de 2025, 23:44:54
    Author     : Vitor Hideo Murakami e Caio Rodrigues

    JSP solicitar adoção de um animal
--%>

<%@page import="model.DAO.AdocaoDAO"%>
<%@page import="model.DAO.AnimalDAO"%>
<%@page contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <title>Adoção</title>
        <link rel="stylesheet" href="style.css">
    </head>

    <body>

        <%
            //Restagando valores dos parâmetros
            String animalNome = request.getParameter("animalNome");
            int animalId = Integer.parseInt(request.getParameter("animalId"));
            int ongId = Integer.parseInt(request.getParameter("ongId"));
            int adotanteId = Integer.parseInt(request.getParameter("adotanteId"));
            String adotanteNome = request.getParameter("adotanteNome");
            String adotanteTelefone = request.getParameter("adotanteTelefone");

            AdocaoDAO adocaoDao = new AdocaoDAO();
            //Inserindo na base de dados a solicitação de adoção
            boolean resultAdocao = adocaoDao.aplicarAdocao(animalNome, animalId, ongId, adotanteId, adotanteNome, adotanteTelefone); 
            
            //Exibindo mensagem de acordo com resultado da operação
            if (resultAdocao == true) { 
        %>
        <div class="display-adocao">
            <div class="box">
                <h1>Solicitação de adoção enviada!</h1>
                <p> A ONG irá analisar seu pedido e entrará em contato em breve.</p>
                <a href="../animais_listar/animais_listar.jsp" class="btn">Voltar ao início</a>
            </div>
        </div>
        <%
            }else {
        %>
        <div class="display-adocao">
            <div class="box">
                <h1 class="h1-erro">Ocorreu um erro!</h1>
                <p class="p-erro"> Não foi possível enviar sua aplicação. Tente novamente mais tarde.</p>
                <a href="../animais_listar/animais_listar.jsp" class="btn erro-btn">Voltar ao início</a>
            </div>
        </div>
        <%
            }
        %>
    </body>
</html>