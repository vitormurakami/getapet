<%-- 
    Document   : adotante_consultar_adocoes
    Created on : 23 de nov. de 2025, 16:32:02
    Author     : Vitor Hideo Murakami e Caio Rodrigues

    JSP para consultar as solicitações de adoção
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
        <title>Consultar adoção</title>
        <link href="style.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>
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
                    //Buscando lista de solicitações do adotante
                    list = adocaoDao.consultarAdocoesPorAdotante();

                    /*Percorrendo lista, para cada registro cria uma linha na tabela contendo as informações da solicitação, 
                    como Nome do animal, status, data e opção de cancelar a solicitação*/
                    for (int i = 0; i < list.size(); i++) { 
                %>
                <tr>
                    <td><%=list.get(i).getAnimalNome()%></td>
                    <td><%=list.get(i).getStatus()%></td>
                    <td><%=list.get(i).getData()%></td>

                    <td>
                        <% 
                            //Se a solicitação estiver em análise, habilitar botão de cancelar solicitação
                            if (list.get(i).getStatus().equals("EM ANALISE")) { 
                        %>
                        <button class="btn-cancelar"
                                onclick="window.location.href = '../animal_cancelar/animal_cancelar.jsp?adocaoId=<%=list.get(i).getId()%>&animalNome=<%=list.get(i).getAnimalNome()%>&animalId=<%=list.get(i).getAnimalId()%>&ongId=<%=list.get(i).getOngId()%>&adotanteId=1'">
                            Cancelar solicitação
                        </button>
                        <%
                            }
                        %>
                    </td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
            
        <div class="center">
            <button class="btn-voltar" onclick="history.back()">Voltar</button>
        </div>


    </body>
</html>
