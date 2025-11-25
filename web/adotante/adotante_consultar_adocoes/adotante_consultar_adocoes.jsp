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
        <link href="style.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>
        <header>
            <nav class="menu">
                <a href="" class="btn">Meus dados</a>
            </nav>
        </header>
        <h1>Minhas adoções</h1>
        <table>
            <thead>
                <tr>
                    <th>Nome do Animal</th>
                    <th>Status de Adoção</th>
                    <th>Data</th>
                    <th>Ação</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<Adocao> list = new ArrayList();
                    AdocaoDAO adocaoDao = new AdocaoDAO();
                    list = adocaoDao.consultarAdocoes();
                    for (int i = 0; i < list.size(); i++) {
                %>
                <tr>
                    <td><%=list.get(i).getAnimalNome()%></td>
                    <td><%=list.get(i).getStatus()%></td>
                    <td>23/11/2025</td>
                <%
                    if(list.get(i).getStatus().equals("EM ANALISE")){
                %>
                    <td><button class="btn-cancelar">Cancelar solicitação</button></td>
                <%
                    }
                %>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>

    </body>
</html>
