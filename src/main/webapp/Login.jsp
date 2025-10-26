<%-- 
    Document   : Login
    Created on : Oct 24, 2025, 10:05:37 PM
    Author     : allmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Iniciar Sesión</title>
    <style>
        body {
            margin: 0;
            font-family: 'Arial', sans-serif;
            color: #fff;
            text-align: center;
            background-image: url('login.jpg');
            background-size: cover;      
            background-repeat: no-repeat; 
            background-position: center;   
            height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
        }

        h2 {
            margin-bottom: 40px;
            font-size: 40px;
            color: plum;
            text-shadow: 0 0 10px #515151, 0 0 20px #515151, 0 0 30px #515151, 0 0 40px #515151;
            animation: floatTitle 3s ease-in-out infinite;
        }

        form {
            background: rgba(0,0,0,0.6);
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 0 10px rgba(255,255,255,0.1);
        }

        .input-box {
            position: relative;
            width: 250px;
            margin-bottom: 30px;
        }

        .input-box input {
            width: 100%;
            padding: 15px 15px;
            border-radius: 5px;
            border: 1px solid #aaa;
            background: rgba(255,255,255,0.1);
            color: white;
            font-size: 16px;
            outline: none;
            transition: 0.3s ease all;
        }

        .input-box input:focus {
            border-color: #8e44ad;
            box-shadow: 0 0 5px #8e44ad;
        }

        .input-box label {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #ccc;
            font-size: 16px;
            pointer-events: none;
            transition: 0.3s ease all;
            background: rgba(0,0,0,0);
            padding: 0 4px;
        }

        .input-box input:focus + label,
        .input-box input:not(:placeholder-shown) + label {
            top: -10px;
            left: 8px;
            font-size: 12px;
            color: #c39bd3;
            background: rgba(0,0,0,0.3);
        }

        button {
            width: 150px;
            padding: 12px;
            background: #8e44ad;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s ease;
            margin-top: 10px;
        }

        button:hover {
            background: #732d91;
        }
        
        p {
            margin-top: 15px;
            font-size: 14px;
        }

        p a {
            color: #732d91;
            text-decoration: none;
        }

        p a:hover {
            text-decoration: underline;
        }

        @keyframes floatTitle {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-5px); }
        }
    </style>
</head>
<body>
    <h2>Iniciar Sesión</h2>

    <%
        String error = (String) request.getAttribute("error");
        if (error != null) {
    %>
        <p style="color:red"><%= error %></p>
    <%
        }
    %>

    <form action="SvLogin" method="POST">
        <div class="input-box">
            <input type="email" name="email" placeholder=" " required>
            <label>Email</label>
        </div>

        <div class="input-box">
            <input type="password" name="password" placeholder=" " required>
            <label>Contraseña</label>
        </div>

        <button type="submit">Ingresar</button>
        <p>¿Aun no tienes cuenta?<a href = "Registro.jsp" > Da clic aqui </a></p>
    </form>
</body>
</html>
