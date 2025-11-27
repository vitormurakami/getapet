<%-- 
    Document   : animal_perfil
    Created on : 16 de nov. de 2025, 20:40:53
    Author     : Vitor Hideo Murakami e Caio Rodrigues

    JSP exibir informações do animal
--%>

<%@page import="model.DAO.AdotanteDAO"%>
<%@page import="model.Adotante"%>
<%@page import="model.Animal"%>
<%@page import="model.DAO.AnimalDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Perfil animal</title>
        <link href="style.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>
        <header>
            <nav class="menu">
                <a href="../adotante_consultar_adocoes/adotante_consultar_adocoes.jsp" class="btn">Minhas adoções</a>
                <a href="/visualizar-adocoes.html" class="btn">Meus dados</a>
            </nav>
        </header>
        <%
            AnimalDAO animalDao = new AnimalDAO();
            Animal animal;

            animal = animalDao.consultarAnimalPorId(Integer.parseInt(request.getParameter("animalId"))); //Consulta dados do animal
            
            Adotante adotante = new Adotante();
            AdotanteDAO adotanteDao = new AdotanteDAO();
            adotante = adotanteDao.consultarIdAdotante(1); //Buscando dados do adotante caso queria solicitar adoção (adotante fixo 1)
        %>

        <main>
            <div class="display-animal-info">
                <div class="info-animal">
                    <img>
                    <div class="descricao-animal">
                        <h1><%=animal.getNome()%></h1>
                        <p>
                            Luna é uma gatinha doce, curiosa e muito carinhosa. Adora tirar longas sonecas ao sol e observa
                            tudo com seus olhinhos atentos. Gosta de brincar com bolinhas e cordões, mas o que mais ama é um
                            bom colo e cafuné
                        </p>
                    </div>

                </div>
                <p class="nome-ong">ONG: Amigos de Pata</p>
                <div class="info-grid">
                    <div class="info-item">
                        <label>Nome</label>
                        <div class="info-box"><%=animal.getNome()%></div>
                    </div>

                    <div class="info-item">
                        <label>Espécie</label>
                        <div class="info-box"><%=animal.getEspecie()%></div>
                    </div>

                    <div class="info-item">
                        <label>Raça</label>
                        <div class="info-box"><%=animal.getRaca()%></div>
                    </div>

                    <div class="info-item">
                        <label>Porte</label>
                        <div class="info-box"><%=animal.getPorte()%></div>
                    </div>

                    <div class="info-item">
                        <label>Peso</label>
                        <div class="info-box"><%=animal.getPeso()%></div>
                    </div>

                    <div class="info-item">
                        <label>Comportamento</label>
                        <div class="info-box"><%=animal.getComportamento()%></div>
                    </div>
                </div>
                <div class="botoes-animal">
                    <button class="botao-voltar" onclick="window.location.href = '../animais_listar/animais_listar.jsp'">Voltar</button>
                    <button class="botao-adotar" onclick="window.location.href = '../animal_adotar/animal_adotar.jsp?animalNome=<%=animal.getNome()%>&animalId=<%=animal.getId()%>&ongId=<%=animal.getOngId()%>&adotanteId=1&adotanteNome=<%=adotante.getNome()%>&adotanteTelefone=<%=adotante.getTelefone()%>'">APLICAR ADOÇÃO!</button>
                </div>

            </div>
        </main>
    </body>

</html>
