<%-- 
    Document   : animal_perfil
    Created on : 16 de nov. de 2025, 20:40:53
    Author     : Vitor
--%>

<%@page import="model.Animal"%>
<%@page import="model.DAO.AnimalDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <%
        AnimalDAO animalDao = new AnimalDAO();
        Animal animal;
        
        animal = animalDao.consultarAnimalPorId(Integer.parseInt(request.getParameter("animalId")));
    %>
    <body>
        <h1><%=animal.getNome()%></h1>
        <button onclick="window.location.href='../animal_adotar/animal_adotar.jsp?animalId=<%=request.getParameter("animalId")%>'">Adotar</button>
    </body>
       
</html>
