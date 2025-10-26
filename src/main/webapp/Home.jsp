<%-- 
    Document   : Home
    Created on : Oct 24, 2025, 10:06:36 PM
    Author     : allmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<%
    String nombre = (String) session.getAttribute("nombre");
    if (nombre == null) {
        response.sendRedirect("Login.jsp");
        return;
    }
%>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Rick and Morty - Personajes</title>
        <style>
            body {
                margin: 0;
                font-family: 'Arial', sans-serif;
                color: #fff;
                text-align: center;

                background-image: url('fondoHome.jpg'); 
                background-size: cover;      
                background-repeat: no-repeat; 
                background-position: center;   
            }
            
            body::before {
                content: "";
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: rgba(0,0,0,0.6); 
                z-index: -1;
            }

            
            h1 {
                font-size: 9em;
                margin-top: 40px;
                color: plum;
                text-shadow: 0 0 10px #515151, 0 0 20px #515151, 0 0 30px #515151, 0 0 40px #515151;
                animation: floatTitle 3s ease-in-out infinite;
            }

            @keyframes floatTitle {
                0%, 100% { transform: translateY(0px); }
                50% { transform: translateY(-15px); }
            }

            
            a, .btn {
                display: inline-block;
                padding: 12px 28px;
                border-radius: 15px;
                font-weight: bold;
                text-decoration: none;
                color: white;
                background: linear-gradient(45deg, #800080, #9b30ff); 
                margin: 10px; 
                transition: all 0.3s ease;
                box-shadow: 0 4px 10px rgba(255, 192, 203, 0.7); 
            }

            a:hover, .btn:hover {
                transform: scale(1.1);
                box-shadow: 0 8px 20px rgba(255, 105, 180, 0.9); 
            }
            
            .container {
                display: flex;
                flex-wrap: wrap;
                justify-content: center;
                margin-top: 30px;
                gap: 25px;
                padding-bottom: 120px;
            }

            .card {
                background: black; 
                border-radius: 20px;
                width: 300px; 
                height: 180px; 
                padding: 15px;
                text-align: center;
                box-shadow: 0 6px 20px rgba(255, 0, 255, 0.5); 
                transition: transform 0.5s ease, box-shadow 0.5s ease;
                position: relative;
                overflow: hidden;
                color: #fff; 
            }

            .card:hover {
                transform: translateY(-10px) rotate(-2deg);
                box-shadow: 0 15px 25px rgba(255, 0, 255, 0.7); 
            }

            .card img {
                width: 120px; 
                height: auto;
                border-radius: 10px;
                float: left;
                margin-right: 15px;
                transition: transform 0.5s ease;
            }

            .card:hover img {
                transform: scale(1.1);
            }

            .card-content {
                display: inline-block;
                vertical-align: top;
                text-align: left;
                max-width: 150px;
            }

            .types, .abilities {
                font-size: 0.85em;
                margin-top: 5px;
            }
            
            footer {
                background: linear-gradient(90deg, gray, black);
                color: white;
                font-weight: bold;
                padding: 15px;
                position: fixed;
                bottom: 0;
                left: 0;
                width: 100%;
                text-align: center;
                font-size: 0.9em;
                letter-spacing: 0.5px;
                z-index: 10; 
            }
        </style> 
    </head>
    <body>
        <nav style="background: rgba(0,0,0,0.7); padding: 15px; text-align: right; font-size: 1.1em;">
            Bienvenido, <strong><%= session.getAttribute("nombre") %></strong>
            <a href="SvLogout" style="margin-left: 20px; color: #ff66ff; text-decoration: none;">Cerrar sesión</a>
        </nav>
        <h1>Rick and Morty</h1>

        <a href="<%= request.getContextPath() %>/SvPersonajes" class="btn">Mostrar Personajes</a>
        <a href="Home.jsp" class="btn">Volver</a>

          <c:if test="${empty lista}">
        </c:if>

        <div class="container">
            <c:if test="${not empty lista}">
                <c:forEach var="p" items="${lista}">
                    <div class="card">
                        <img src="${p.image}" alt="${p.name}">
                        <h2>${p.name}</h2>
                        <p>Especie: ${p.species}</p>
                        <p>Genero: ${p.gender}</p>
                        <p>Estado: ${p.status}</p>
                    </div>
                </c:forEach>
            </c:if>
        </div>

        <footer>
            Ana Lila Ibarra Gamez 252569
        </footer>

    </body>
</html>