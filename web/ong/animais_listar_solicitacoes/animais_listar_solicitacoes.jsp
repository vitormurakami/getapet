<%-- 
    Document   : animais_listar
    Created on : 16 de nov. de 2025, 16:43:16
    Author     : Vitor Hideo Murakami e Caio Rodrigues

    JPS para listar as solicitações de adoção para um animal
--%>
<%@page import="model.DAO.AdocaoDAO"%>
<%@page import="model.Adocao"%>
<%@page import="model.DAO.AnimalDAO"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.Animal"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Lista de animais</title>
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <h1>Solicitações de adoção para</h1>
        <h1><%=request.getParameter("animalNome")%></h1>
        <table>
            <thead>
                <tr>
                    <th>Nome do adotante</th>
                    <th>Contato</th>
                    <th>Data</th>
                    <th>Ação</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<Adocao> list = new ArrayList();
                    AdocaoDAO adocaoDao = new AdocaoDAO();
                    //Buscando lista de solicitações de adoção para um animal
                    list = adocaoDao.listarSolicitacoesPorAnimal(Integer.parseInt(request.getParameter("animalId"))); 

                    //Percorrendo lista, para cada resultado cria uma linha na tabela com os dados do adotante e um botão para aprovar a solicitação
                    for (int i = 0; i < list.size(); i++) {
                %>
                <tr>
                    <td><%=list.get(i).getAdotanteNome()%></td>
                    <td><%=list.get(i).getAdotanteTelefone()%></td>
                    <td><%=list.get(i).getData()%></td>
                    <td>
                        <button class="btn-aprovar"
                                onclick="window.location.href = '../animal_aprovar_adocao/animal_aprovar_adocao.jsp?adocaoId=<%=list.get(i).getId()%>'">
                            Aprovar Adoção!
                        </button>
                    </td>
                </tr>
                <%
                    }

                %>
            </tbody>

        </table>
        <%                
            if (list.isEmpty()) { // se a lista estiver vazia exibir a mensagem abaixo
        %>
        <h2>Não há solicitações de adoção para este animal</h2>
        <%
            }
        %>
        <div class="center">
            <button class="btn-voltar" onclick="history.back()">Voltar</button>
        </div>


    </body>
</html>
