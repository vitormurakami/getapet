<%-- 
    Document   : adotante_consultar_adocoes
    Created on : 23 de nov. de 2025, 16:32:02
    Author     : Vitor Hideo Murakami e Caio Rodrigues
--%>

<%@page import="model.Adocao"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.DAO.AdocaoDAO"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <header>
            <nav class="menu">
                <a href="../adotante_consultar_adocoes/adotante_consultar_adocoes.jsp" class="btn">Minhas adoções</a>
                <a href="" class="btn">Meus dados</a>
            </nav>
        </header>
        <main class="container">
            <section class="lista-animais">
                <%
                    List<Adocao> list = new ArrayList();
                    AdocaoDAO adocaoDao = new AdocaoDAO();
                    list = adocaoDao.consultarAdocoes();
                    for (int i = 0; i < list.size(); i++) {
                %>
                <div class="animal-card">
                    <input type="text" value="<%=list.get(i).getStatus()%>" disabled>
                    
                    <button class="btn-delete">Del.</button>
                    <button class="btn-edit">Editar</button>
                </div>
                <%
                    }
                %>
            </section>
            <aside class="sidebar">
                <button class="btn-action add">Adicionar um animal</button>
                <button class="btn-action view">Visualizar adoções</button>
            </aside>

        </main>

    </body>
</html>
