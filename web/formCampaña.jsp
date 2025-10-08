<%-- 
    Document   : formCampaña
    Created on : 7/10/2025, 10:23:33 a. m.
    Author     : Pc
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Crear Campaña</title>
<style>
:root{
    --bg1:#0f172a;
    --bg2:#071033;
    --accent:#7c5cff;
    --accent2:#3ad7a6;
    --text:#e6eef8;
    --muted:#b8c3d9;
}
*{box-sizing:border-box;margin:0;padding:0}
body{
    font-family:'Inter',system-ui,sans-serif;
    background:radial-gradient(1200px 700px at 10% 10%,rgba(124,92,255,0.12),transparent 8%),
               radial-gradient(900px 600px at 90% 90%,rgba(58,215,166,0.08),transparent 8%),
               linear-gradient(180deg,var(--bg1),var(--bg2));
    color:var(--text);
    min-height:100vh;
    display:flex;
    align-items:flex-start;
    justify-content:center;
    padding:60px 20px;
    animation:fadeIn .7s ease;
}
.form-container{
    width:100%;
    max-width:700px;
    background:rgba(255,255,255,0.04);
    backdrop-filter:blur(10px);
    border:1px solid rgba(255,255,255,0.08);
    box-shadow:0 12px 40px rgba(0,0,0,0.45);
    border-radius:18px;
    padding:40px 50px;
    display:flex;
    flex-direction:column;
    align-items:center;
    gap:20px;
}
h2{
    text-align:center;
    margin-bottom:10px;
    font-size:26px;
    background:linear-gradient(90deg,var(--accent),var(--accent2));
    -webkit-background-clip:text;
    -webkit-text-fill-color:transparent;
}
label{
    font-weight:600;
    color:var(--muted);
    margin-bottom:6px;
    display:block;
}
input[type="text"],
textarea{
    width:100%;
    padding:10px 12px;
    font-size:15px;
    border:none;
    border-radius:8px;
    background:rgba(255,255,255,0.08);
    color:white;
    box-shadow:inset 0 0 0 1px rgba(255,255,255,0.12);
    transition:all .3s ease;
}
textarea{resize:none;height:120px}
input:focus,textarea:focus{outline:none;box-shadow:0 0 0 2px var(--accent2);}

/* Botones: mismo tamaño y estilo */
.btn{
    width:250px;
    padding:14px;
    font-size:16px;
    font-weight:600;
    border:none;
    border-radius:12px;
    color:white;
    background:linear-gradient(90deg,var(--accent),var(--accent2));
    cursor:pointer;
    box-shadow:0 8px 24px rgba(124,92,255,0.2);
    transition:transform .2s ease, box-shadow .2s ease;
}
.btn:hover{
    transform:translateY(-2px) scale(1.02);
    box-shadow:0 10px 30px rgba(124,92,255,0.25);
}

/* Contenedores de los botones centrados */
.button-row{
    width:100%;
    display:flex;
    justify-content:center;
    gap:12px;
    margin-top:6px;
}

@keyframes fadeIn{
    from{opacity:0;transform:translateY(20px)}
    to{opacity:1;transform:translateY(0)}
}
</style>
</head>
<body>

<div class="form-container">

    <!-- FORMULARIO PRINCIPAL: al enviar requiere los campos -->
    <form action="CampañaControl" method="POST" style="width:100%; display:flex; flex-direction:column; gap:18px;">
        <h2>Crear Campaña</h2>

        <div class="form-group" style="width:100%;">
            <label for="titulo">Título de la Campaña</label>
            <input type="text" name="titulo" id="titulo" required>
        </div>

        <div class="form-group" style="width:100%;">
            <label for="descripcion">Descripción</label>
            <textarea name="descripcion" id="descripcion" required></textarea>
        </div>

        <!-- Campos ocultos -->
        <input type="hidden" name="idUsuario" value="<%= session.getAttribute("idUsuario") %>">
        <input type="hidden" name="accion" value="registrar">

        <!-- Botón de guardar (dentro del formulario) -->
        <div class="button-row">
            <button type="submit" class="btn">Guardar Campaña</button>
        </div>
    </form>

    <!-- BOTÓN VOLVER: FORMULARIO SEPARADO, fuera del form principal -->
    <div class="button-row" style="margin-top:8px;">
        <form action="menu.jsp" method="GET">
            <button type="submit" class="btn">Volver al Menú</button>
        </form>
    </div>

</div>

</body>
</html>

