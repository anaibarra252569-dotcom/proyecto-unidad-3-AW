<%-- 
    Document   : Registro
    Created on : Oct 24, 2025, 10:07:18 PM
    Author     : allmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel = "stylesheet" type = "text/css" href = "styleR.css">
    <title>Registro de Usuario</title>
    <style>
        body {
            margin: 0;
            font-family: 'Arial', sans-serif;
            color: #fff;
            background-image: url('registro.jpg');
            background-size: cover;
            background-repeat: no-repeat;
            background-position: center;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        section {
            display: flex;
            justify-content: center;
            align-items: center;
            background: rgba(0,0,0,0.6);
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 0 20px rgba(255,255,255,0.2);
            width: 800px;
            height: 500px;
        }

        .izq {
            flex: 1;
            display: flex;
            margin-top: 20px;
            justify-content: center;
            align-items: center;
            background: rgba(0,0,0,0.4);
        }

        .izq img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .der {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 30px;
        }

        h2 {
            margin-bottom: 30px;
            font-size: 36px;
            color: greenyellow;
            text-shadow: 0 0 10px #06402B, 0 0 20px #06402B, 0 0 30px #06402B;
            animation: floatTitle 3s ease-in-out infinite;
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
            color: #00ff00;
            background: rgba(0,0,0,0.3);
        }

        button {
            width: 150px;
            padding: 12px;
            background: #06402B;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s ease;
            margin-top: 10px;
        }

        button:hover {
            background: #00ff00;
        }

        p {
            margin-top: 15px;
            font-size: 14px;
        }

        p a {
            color: #00ff00;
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
        <div>
            <section>
            <div class="izq">
                <img src="reg.gif" alt="fondo">
            </div>

            <div class="der">
                <h2>REGISTRARSE</h2>
                <form action="SvRegistro" method="POST">
                    <div class="input-box">
                        <input type="text" name="nombre" required placeholder = " " />
                        <label> Nombre </label>
                    </div>
                    <div class="input-box">
                        <input type="text" name="email" required placeholder = " " />
                        <label> Email </label>
                    </div>
                    <div class = "input-box">
                        <input type = "password" name ="password" required  placeholder = " " />
                        <label> Contrasena </label>
                    </div>
                    <button type="submit">Enviar</button>
                    <p>¿Ya tienes una cuenta?<a href = "Login.jsp" > Da clic aqui </a></p>
                </form>
            </div>
        </section>
        </div>
    </body>
</html>