<%-- 
    Document   : animal_adotar
    Created on : 18 de nov. de 2025, 23:44:54
    Author     : Vitor Hideo Murakami e Caio Rodrigues
--%>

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
        boolean result;
        result = animalDao.adotarAnimal(Integer.parseInt(request.getParameter("animalId")));
        
        if(result == true){
        %>
            <h2>Animal adotado com sucesso</h2>  
        <%
        }else{
        %>
            <h2>Ocorreu um erro, tente mais tarde</h2>
        <%    
        }
    %>
        
</html>
