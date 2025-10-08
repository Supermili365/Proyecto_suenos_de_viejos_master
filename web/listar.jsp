<%-- 
    Document   : listar
    Created on : 6/10/2025, 8:46:51 p. m.
    Author     : Pc
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="modelo.Usuario" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Lista de Usuarios</title>
    <style>
        :root {
            --bg1: #0f172a;
            --bg2: #071033;
            --accent: #7c5cff;
            --accent2: #3ad7a6;
            --text: #e6eef8;
            --white: #ffffff;
        }

        body {
            background: linear-gradient(135deg, var(--bg1), var(--bg2));
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: var(--text);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: flex-start;
            min-height: 100vh;
            margin: 0;
            padding: 40px 20px;
        }

        h1 {
            color: var(--white);
            text-align: center;
            margin-bottom: 20px;
            font-size: 2em;
            text-shadow: 0px 0px 10px var(--accent);
        }

        .container {
            background-color: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(6px);
            border-radius: 16px;
            padding: 25px;
            width: 85%;
            max-width: 900px;
            box-shadow: 0 0 20px rgba(0,0,0,0.3);
        }

        form {
            text-align: center;
            margin-bottom: 25px;
        }

        button {
            padding: 10px 20px;
            border-radius: 8px;
            border: none;
            outline: none;
            font-size: 15px;
            background: var(--accent);
            color: var(--white);
            cursor: pointer;
            transition: background 0.3s ease;
            margin: 5px;
        }

        button:hover {
            background: var(--accent2);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: rgba(255,255,255,0.05);
            border-radius: 12px;
            overflow: hidden;
        }

        th, td {
            padding: 12px 15px;
            text-align: center;
        }

        th {
            background-color: var(--accent);
            color: white;
            font-weight: bold;
        }

        tr:nth-child(even) {
            background-color: rgba(255,255,255,0.05);
        }

        tr:hover {
            background-color: rgba(255,255,255,0.1);
        }

        td {
            color: var(--text);
        }
    </style>
</head>
<body>

<h1>Lista de Usuarios Registrados</h1>

<div class="container">

 
    <form action="UsuarioControl" method="POST">
        <button type="submit" name="accion" value="listar">Listar Usuarios</button>
    </form>


    <form action="menu.jsp" method="GET">
        <button type="submit">Volver al Menú</button>
    </form>


    <%
        List<Usuario> listaUsuarios = (List<Usuario>) request.getAttribute("listaUsuarios");
        if (listaUsuarios != null) {
    %>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Documento</th>
                    <th>Nombre</th>
                    <th>Apellidos</th>
                    <th>Rol</th>
                </tr>
            </thead>
            <tbody>
                <%
                    if (!listaUsuarios.isEmpty()) {
                        for (Usuario u : listaUsuarios) {
                %>
                            <tr>
                                <td><%= u.getCodUsuario() %></td>
                                <td><%= u.getDocumentoUsuario() %></td>
                                <td><%= u.getNombreUsuario() %></td>
                                <td><%= u.getApellidosUsuario() %></td>
                                <td><%= u.getIdRol() %></td>
                            </tr>
                <%
                        }
                    } else {
                %>
                        <tr>
                            <td colspan="5">No hay usuarios registrados.</td>
                        </tr>
                <%
                    }
                %>
            </tbody>
        </table>
    <%
        }
    %>
</div>

</body>
</html>

