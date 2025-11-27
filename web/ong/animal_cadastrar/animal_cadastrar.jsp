<%-- 
    Document   : animal_cadastrar
    Created on : 24 de nov. de 2025, 00:43:56
    Author     : Vitor Hideo Murakami

    JSP para cadastrar um novo animal
--%>

<%@page import="model.Animal"%>
<%@page import="model.DAO.AnimalDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="styleResult.css" rel="stylesheet" type="text/css"/>
        <title>Cadastro animal</title>
    </head>
    <body>
        <%
            //Instanciando novo animal e setando informações recebidas do formulário
            AnimalDAO animalDao = new AnimalDAO();
            Animal animal = new Animal();
            
            animal.setOngId(1); //Fixando ong 1
            animal.setNome(request.getParameter("nome"));
            animal.setDescricao(request.getParameter("descricao"));
            animal.setPorte(request.getParameter("porte"));
            animal.setRaca(request.getParameter("raca"));
            animal.setComportamento(request.getParameter("comportamento"));
            animal.setEspecie(request.getParameter("especie"));
            animal.setPeso(Double.parseDouble(request.getParameter("peso")));
            animal.setStatus("DISPONIVEL");
            animal.setPeso(Double.parseDouble(request.getParameter("peso")));
           
            boolean result = animalDao.cadastrar(animal); //Cadastrando animal no banco de dados
            if (result == true) { //Se o cadastro der certo exibe a mensagem de sucesso abaixo
        %>
        <div class="display">
            <div class="box">
                <h1>Sucesso!</h1>
                <p>Animal cadastrado com sucesso.</p>
                <a href="../animais_listar/animais_listar.jsp" class="btn">Voltar à lista</a>
            </div>
        </div>
        <%
        } else { //Se o cadastro der erro exibe a mensagem de erro abaixo
        %>
        <div class="display">
            <div class="box">
                <h1>Erro!</h1>
                <p>Ocorreu um erro ao cadastrar</p>
                <a href="../animais_listar/animais_listar.jsp" class="btn">Voltar à lista</a>
            </div>
        </div>
        <%
            }
        %>
    </body>
</html>
