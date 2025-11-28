<%-- 
    Document   : adotante_alterar_dados
    Created on : 23 de nov. de 2025, 21:12:57
    Author     : Vitor Hideo e Caio Rodrigues

    JSP alterar dados cadastrais do adotante
--%>

<%@page import="model.DAO.AdotanteDAO"%>
<%@page import="model.Adotante"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Alterar dados adotante</title>
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <%
            //Instancia do Objeto
            Adotante adotante = new Adotante();

            //Atribuindo valores ao obj
            adotante.setNome(request.getParameter("nome"));
            adotante.setEmail(request.getParameter("email"));
            adotante.setTelefone(request.getParameter("telefone"));
            adotante.setSenha(request.getParameter("senha"));

            //Gravando dados no banco
            AdotanteDAO adotanteDao = new AdotanteDAO();

            //Se sucesso, exibir mensagem de sucesso
            if (adotanteDao.alterar(adotante)) { 
        %>
        <div class="display-alterar-adoatante">
            <div class="box">
                <h1>Sucesso!</h1>
                <a href="../animais_listar/animais_listar.jsp" class="btn">Voltar à lista</a>
            </div></div>
            <%
            //Senão, exibir mensagem de erro
            } else { 
            %>

        <div>
            <h1>Erro!</h1>
            <p>Ocorreu um erro ao cadastrar</p>
            <a href="../animais_listar/animais_listar.jsp" class="btn">Voltar à lista</a>
        </div>            
        <%
            }
        %>
    </body>
</html>
