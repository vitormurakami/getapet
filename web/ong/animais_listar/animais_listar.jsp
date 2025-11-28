<%-- 
    Document   : animais_listar
    Created on : 16 de nov. de 2025, 16:43:16
    Author     : Vitor Hideo Murakami e Caio Rodrigues

    JSP para listar os animais da ong
--%>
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
        <header>
            <nav class="menu">
                <a href="../animal_cadastrar/index.html" class="btn-header">Cadastrar animal</a>
            </nav>
        </header>
        <h1>Animais da Ong</h1>
        <%
            List<Animal> animais = new ArrayList<>();
            AnimalDAO animalDAO = new AnimalDAO();
            animais = animalDAO.listar(); //Buscando animais na base de dados
            
            
            if (animais == null || animais.isEmpty()) { // se não existir animal exibe a mensagem abaixo
        %>
        <p>Nenhum animal encontrado</p>
        <%
        } else { // Se existir animal, monte a tabela abaixo
        %>
        <table>
            <thead>
                <tr>
                    <th>Nome</th>
                    <th>Status</th>
                    <th>Ação</th>
                </tr>
            </thead>
            <tbody>
                <%
                    for (int i = 0; i < animais.size(); i++) { 
                    /*Percorrendo a lista, para cada animal será criado uma nova linha com 
                    alguns dados e ações de visualizar as aplicações de adoção e excluir animal*/
                %>

                <tr>
                    <td><%=animais.get(i).getNome()%></td>
                    <td><%=animais.get(i).getStatus()%></td>
                    <td>
                        <button class="btn-aprovar"
                                onclick="window.location.href = '../animais_listar_solicitacoes/animais_listar_solicitacoes.jsp?animalNome=<%=animais.get(i).getNome()%>&animalId=<%=animais.get(i).getId()%>'">
                            Solicitações
                        </button>
                        <button class="btn-cancelar"
                                onclick="window.location.href = '../animal_excluir/animal_excluir.jsp?animalId=<%=animais.get(i).getId()%>'">
                            Remover
                        </button>
                    </td>
                </tr>

                <%
                        }
                    }
                %>
            </tbody>
        </table>
    </body>
</html>
