<%-- 
    Document   : animal_adotar
    Created on : 18 de nov. de 2025, 23:44:54
    Author     : Vitor Hideo Murakami e Caio Rodrigues

    JSP para aprovar a solicitação de adoção
--%>

<%@page import="model.Adocao"%>
<%@page import="model.DAO.AdocaoDAO"%>
<%@page import="model.DAO.AnimalDAO"%>
<%@page contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <title>Aprovar adoção</title>
        <link rel="stylesheet" href="style.css">
    </head>

    <body>

        <%
            int adocaoId = Integer.parseInt(request.getParameter("adocaoId"));
            
            AdocaoDAO adocaoDao = new AdocaoDAO();
            Adocao adocao = new Adocao();
            AnimalDAO animalDao = new AnimalDAO();
            adocao = adocaoDao.consultarAdocaoPorId(adocaoId);
            //Atualizando o status da solicitação de adoção de EM ANALISE para ADOTADO 
            boolean resultAdocaoUpdate = adocaoDao.animalAdotado(adocao.getId(), adocao.getAnimalId()); 
            
            //Atualizando o status do animal de DISPONIVEL para ADOTADO
            boolean resultAnimalUpdate = animalDao.animalAdotado(adocao.getAnimalId()); 
            
            //Se as duas operações derem certo exiba a mensagem abaixo
            if (resultAdocaoUpdate == true && resultAnimalUpdate == true) { 
        %>
        <div class="display-adocao">
            <div class="box">
                <h1>Adoção finalizada com sucesso!</h1>
                <p></p>
                <a href="../animais_listar/animais_listar.jsp" class="btn">Voltar ao início</a>
            </div>
        </div>
        <%
            }else { //Se uma das operações der errado exiba a mensagem abaixo
        %>
        <div class="display-adocao">
            <div class="box">
                <h1 class="h1-erro">Ocorreu um erro!</h1>
                <p class="p-erro"> Não foi possível finalizar adoção. Tente novamente mais tarde.</p>
                <a href="../animais_listar/animais_listar.jsp" class="btn erro-btn">Voltar ao início</a>
            </div>
        </div>
        <%
            }
        %>
    </body>
</html>