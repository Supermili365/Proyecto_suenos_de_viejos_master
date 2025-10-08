<%-- 
    Document   : menu
    Created on : 6/10/2025, 8:43:32 p. m.
    Author     : Pc
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Menú Principal</title>
    <style>
        :root {
            --bg1: #0f172a;
            --bg2: #071033;
            --accent: #7c5cff;
            --accent2: #3ad7a6;
            --text: #e6eef8;
            --muted: #b8c3d9;
        }

        body {
            font-family: 'Inter', system-ui, sans-serif;
            background: linear-gradient(180deg, var(--bg1), var(--bg2));
            color: var(--text);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .menu-container {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 18px;
            padding: 40px 60px;
            text-align: center;
            box-shadow: 0 12px 40px rgba(0, 0, 0, 0.45);
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        h2 {
            font-size: 28px;
            margin-bottom: 25px;
            color: white;
            background: linear-gradient(90deg, var(--accent), var(--accent2));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .menu-btn {
            display: block;
            width: 100%;
            padding: 14px 0;
            font-size: 16px;
            font-weight: 600;
            color: white;
            text-decoration: none;
            background: linear-gradient(90deg, var(--accent), var(--accent2));
            border-radius: 10px;
            box-shadow: 0 8px 24px rgba(124, 92, 255, 0.25);
            transition: all 0.3s ease;
        }

        .menu-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(124, 92, 255, 0.35);
        }

        .logout-btn {
            background: linear-gradient(90deg, #ff4b4b, #ff8a5c);
            box-shadow: 0 8px 24px rgba(255, 75, 75, 0.25);
        }

        .logout-btn:hover {
            box-shadow: 0 10px 30px rgba(255, 75, 75, 0.35);
        }

        @media (max-width: 600px) {
            .menu-container {
                padding: 30px 40px;
                width: 90%;
            }
        }
    </style>
</head>
<body>

<div class="menu-container">
    <h2>Menú Principal</h2>
    <a href="listar.jsp" class="menu-btn">📋 Listar Usuarios</a>
    <a href="formCampaña.jsp" class="menu-btn">➕ Crear Campaña</a>
    <a href="listarCampañas.jsp" class="menu-btn">📢 Listar Campañas</a>
    <a href="login.jsp" class="menu-btn logout-btn">🚪 Cerrar Sesión</a>
</div>

</body>
</html>
