<%-- 
    Document   : adotante_consultar_dados
    Created on : 23 de nov. de 2025, 18:26:02
    Author     : Vitor Hideo e Caio Rodrigues

    JSP para consultar e apresentar dados do adotante
--%>

<%@page import="model.DAO.AdotanteDAO"%>
<%@page import="model.Adotante"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Atualizar Conta</title>
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <div class="container">
            <h1>Sua conta</h1>
            <%
                // Instância do Objeto           
                Adotante adotante = new Adotante();

                //Consultar dados do adotante e apresentar no formulário abaixo para a alteração
                AdotanteDAO adotanteDao = new AdotanteDAO();
                adotante = adotanteDao.consultarIdAdotante(1);
            %>
            <form class="form-adotante" method="post" action="adotante_alterar_dados.jsp">
                <label for="nome">Nome</label>
                <input type="text" id="nome" name="nome" value="<%=adotante.getNome()%>">

                <label for="email">E-mail</label>
                <input type="text" id="email" name="email" value="<%=adotante.getEmail()%>">

                <label for="telefone">Telefone</label>
                <input type="text" id="telefone" name="telefone" value="<%=adotante.getTelefone()%>">

                <label for="senha">Senha</label>
                <input type="password" id="senha" name="senha" value="<%=adotante.getSenha()%>">

                <button class="btn">Atualizar</button>

            </form>
        </div>
    </body>
</html>
