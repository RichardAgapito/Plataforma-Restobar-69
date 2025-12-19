<%@page import="DTO.UsuarioDTO"%>
<%

   
    if ("logout".equals(request.getParameter("action"))) {

        HttpSession sesionLogout = request.getSession(false);
      
        if (sesionLogout != null) {
            sesionLogout.invalidate();
        }
        response.sendRedirect("index.jsp");
        return;
    }

   
    HttpSession sesion = request.getSession(false);
    UsuarioDTO usuario = (sesion != null) ? (UsuarioDTO) sesion.getAttribute("usuarioLogueado") : null;

    if (usuario == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistema Restobar</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif; margin: 0; height: 100vh;
            background-image: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)), url('https://images.unsplash.com/photo-1555396273-367ea4eb4db5?q=80&w=1974&auto=format&fit=crop');
            background-size: cover; background-position: center;
            display: flex; justify-content: center; align-items: center; color: white;
        }
        .main-container {
            position: relative; background: rgba(17, 24, 39, 0.8);
            padding: 50px; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.5);
            text-align: center; max-width: 1100px; 
            width: 90%;
            border: 1px solid rgba(255, 255, 255, 0.2); backdrop-filter: blur(10px);
        }
        h1 {
            font-size: 3.5em; font-weight: 700; margin-bottom: 50px;
            text-shadow: 2px 2px 10px rgba(0,0,0,0.5);
        }
        p { font-size: 1.2em; margin-bottom: 40px; color: #ddd; }
        .nav-container {
            display: grid;
            grid-template-columns: repeat(5, 1fr); 
            gap: 20px; 
        }
        .nav-link {
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            padding: 20px; 
            text-decoration: none; color: white; font-size: 1em; 
            font-weight: 600;
            border-radius: 10px; transition: transform 0.3s ease, background-color 0.3s ease;
            position: relative; overflow: hidden; border: 1px solid transparent;
        }
        .nav-link .icon { font-size: 2.5em; margin-bottom: 10px; }
        .nav-link:before {
            content: ''; position: absolute; top: 0; left: -100%; width: 100%; height: 100%;
            background: linear-gradient(120deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            transition: left 0.6s ease;
        }
        .nav-link:hover { transform: scale(1.05); border-color: rgba(255, 255, 255, 0.3); }
        .mesas { background-color: #5a6268; }
        .productos { background-color: #218838; }
        .pedidos { background-color: #0056b3; }
        .ventas { background-color: #563d7c; }
        .usuarios { background-color: #17a2b8; } 
        .top-right-controls {
            position: absolute; top: 25px; right: 25px;
            display: flex; align-items: center; gap: 15px;
        }
        .user-info {
            font-size: 0.9em; font-weight: 500; color: #ddd;
            background-color: rgba(0,0,0,0.2); padding: 8px 12px; border-radius: 5px;
        }
        .logout-button {
            color: white; background-color: #c82333; padding: 8px 16px;
            border-radius: 5px; text-decoration: none; font-weight: 600;
            transition: background-color 0.3s ease;
        }
        .logout-button:hover { background-color: #a71d2a; }
    </style>
</head>
<body>
    <div class="main-container">
        <div class="top-right-controls">
            <span class="user-info">Usuario: <%= usuario.getNombreUsuario() %></span>

            <a href="pagina.jsp?action=logout" class="logout-button">Cerrar Sesión</a>
        </div>

        <h1>Sistema Restobar 69</h1>       
        <div class="nav-container">
            <a href="gestionMesas.jsp" class="nav-link mesas">
                <span class="icon">🛋️</span>
                <span>Gestionar Mesas</span>
            </a>
            <a href="gestionProductos.jsp" class="nav-link productos">
                <span class="icon">📦</span>
                <span>Gestionar Productos</span>
            </a>
            <a href="gestionPedidos.jsp" class="nav-link pedidos">
                <span class="icon">📝</span>
                <span>Gestionar Pedidos</span>
            </a>
            <a href="gestionPagos.jsp" class="nav-link ventas">
                <span class="icon">📈</span>
                <span>Reporte de Ventas</span>
            </a>
            <a href="gestionUsuarios.jsp" class="nav-link usuarios">
                <span class="icon">👤</span>
                <span>Gestionar Usuarios</span>
            </a>
        </div>
    </div>
</body>
</html>
