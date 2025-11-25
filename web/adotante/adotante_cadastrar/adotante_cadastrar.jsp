<%-- 
    Document   : adotante_cad
    Created on : 22 de nov. de 2025, 17:39:50
    Author     : Vitor Hideo Murakami e Caio Rodrigues
--%>

<%@page import="model.DAO.AdotanteDAO"%>
<%@page import="model.Adotante"%>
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
            Adotante adotante = new Adotante();
            adotante.setNome(request.getParameter("nome"));
            adotante.setEmail(request.getParameter("email"));
            adotante.setTelefone(request.getParameter("telefone"));
            adotante.setSenha(request.getParameter("senha"));

            AdotanteDAO adotanteDao = new AdotanteDAO();
            if (adotanteDao.cadastrar(adotante)) {
        %><h2>Cadastro realizado, volte a tela principal</h2> <%
                } else {
        %><h2>Cadastro não realizado, verifique os dados</h2><%
                    }
        %>
    </body>
</html>
