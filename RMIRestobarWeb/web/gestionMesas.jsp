<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="java.util.List" %>
        <%@ page import="Control.MesaControl" %>
            <%@ page import="DTO.MesaDTO" %>
                <% MesaControl mesaControl=new MesaControl(); String mensaje="" ; String
                    accion=request.getParameter("accion"); // Desvincula mesas if ("desvincular".equals(accion)) { try {
                    int idMesaHija=Integer.parseInt(request.getParameter("id_mesa_hija")); if
                    (mesaControl.unirMesa(idMesaHija, 0)) { // 0 para desvincular
                    mensaje="<div class='message success'>Mesa desvinculada correctamente.</div>" ; } else {
                    mensaje="<div class='message error'>No se pudo desvincular la mesa.</div>" ; } } catch (Exception e)
                    { mensaje="<div class='message error'>Error al procesar la desvinculación.</div>" ; } } // Agregar y
                    unir las mesas if (request.getMethod().equalsIgnoreCase("POST")) { if ("agregar".equals(accion)) {
                    try { String numeroMesa=request.getParameter("numero_mesa"); int
                    capacidad=Integer.parseInt(request.getParameter("capacidad")); MesaDTO nuevaMesa=new MesaDTO();
                    nuevaMesa.setNumero_mesa(numeroMesa); nuevaMesa.setCapacidad(capacidad); nuevaMesa.setEstado('L');
                    if (mesaControl.agregarMesa(nuevaMesa)) { mensaje="<div class='message success'>Mesa '" + numeroMesa
                    + "' agregada.</div>" ; } else {
                    mensaje="<div class='message error'>Error al agregar. ¿Número duplicado?</div>" ; } } catch
                    (Exception e) { mensaje="<div class='message error'>Error en los datos de entrada.</div>" ; } } else
                    if ("unir".equals(accion)) { try { int
                    idMesaHija=Integer.parseInt(request.getParameter("id_mesa_hija")); int
                    idMesaPadre=Integer.parseInt(request.getParameter("id_mesa_padre")); if (idMesaHija !=0 &&
                    mesaControl.unirMesa(idMesaHija, idMesaPadre)) {
                    mensaje="<div class='message success'>Mesa unida correctamente.</div>" ; } else if (idMesaHija !=0)
                    { mensaje="<div class='message error'>No se pudo unir la mesa.</div>" ; } } catch (Exception e) {
                    mensaje="<div class='message error'>Error al procesar la unión.</div>" ; } } } List<MesaDTO>
                    listaMesas = mesaControl.listarMesas();
                    %>

                    <!DOCTYPE html>
                    <html lang="es">

                    <head>
                        <meta charset="UTF-8">
                        <meta name="viewport" content="width=device-width, initial-scale=1.0">
                        <title>Gestión de Mesas - Restobar</title>
                        <link rel="preconnect" href="https://fonts.googleapis.com">
                        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
                        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap"
                            rel="stylesheet">
                        <style>
                            body {
                                font-family: 'Poppins', sans-serif;
                                background-color: #f0f2f5;
                                color: #333;
                                margin: 0;
                                padding: 0;
                            }

                            .main-layout {
                                display: grid;
                                grid-template-columns: 350px 1fr;
                                height: 100vh;
                            }

                            .sidebar {
                                background: #ffffff;
                                padding: 30px;
                                box-shadow: 5px 0 15px rgba(0, 0, 0, 0.05);
                                display: flex;
                                flex-direction: column;
                            }

                            .sidebar h1 {
                                color: #1a2c4e;
                                text-align: center;
                                margin-bottom: 30px;
                            }

                            .content {
                                padding: 30px;
                                overflow-y: auto;
                            }

                            .content h2 {
                                color: #1a2c4e;
                                text-align: center;
                                margin-bottom: 30px;
                            }

                            .form-container {
                                background: #f8f9fa;
                                padding: 25px;
                                border-radius: 12px;
                                margin-bottom: 20px;
                            }

                            .form-group {
                                margin-bottom: 15px;
                            }

                            .form-group label {
                                display: block;
                                margin-bottom: 8px;
                                font-weight: 600;
                                color: #555;
                            }

                            .form-group input,
                            .form-group select {
                                width: 100%;
                                box-sizing: border-box;
                                padding: 12px;
                                border: 1px solid #ccc;
                                border-radius: 8px;
                                font-size: 1em;
                            }

                            .btn {
                                background-color: #007bff;
                                color: white;
                                width: 100%;
                                padding: 12px 20px;
                                border: none;
                                border-radius: 8px;
                                cursor: pointer;
                                font-size: 16px;
                                font-weight: bold;
                                transition: background-color 0.3s;
                            }

                            .btn:hover {
                                background-color: #0056b3;
                            }

                            .mesas-grid {
                                display: grid;
                                grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
                                gap: 25px;
                            }

                            .mesa-card {
                                background: #fff;
                                border-radius: 12px;
                                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
                                text-align: center;
                                transition: transform 0.2s, box-shadow 0.2s;
                                display: flex;
                                flex-direction: column;
                            }

                            .mesa-card:hover {
                                transform: translateY(-5px);
                                box-shadow: 0 8px 25px rgba(0, 0, 0, 0.12);
                            }

                            .mesa-header {
                                padding: 10px;
                                border-bottom: 1px solid #eee;
                            }

                            .mesa-header h3 {
                                margin: 0;
                                font-size: 2.5em;
                                color: #1a2c4e;
                            }

                            .mesa-body {
                                padding: 15px;
                                flex-grow: 1;
                            }

                            .mesa-body p {
                                margin: 5px 0;
                                color: #555;
                            }

                            .status-badge {
                                display: inline-block;
                                padding: 5px 12px;
                                border-radius: 20px;
                                font-weight: 600;
                                color: white;
                            }

                            .status-libre {
                                background-color: #28a745;
                            }

                            .status-ocupada {
                                background-color: #dc3545;
                            }

                            .mesas-unidas {
                                border-top: 1px dashed #ccc;
                                margin-top: 15px;
                                padding-top: 15px;
                                text-align: left;
                            }

                            .mesas-unidas p {
                                margin: 4px 0;
                                font-size: 0.9em;
                                display: flex;
                                justify-content: space-between;
                                align-items: center;
                            }

                            .btn-unjoin {
                                background-color: #dc3545;
                                color: white;
                                text-decoration: none;
                                font-weight: bold;
                                font-size: 0.8em;
                                padding: 4px 8px;
                                border-radius: 5px;
                                border: none;
                                cursor: pointer;
                                transition: background-color 0.2s;
                            }

                            .btn-unjoin:hover {
                                background-color: #c82333;
                            }

                            .union-form {
                                margin-top: auto;
                                padding: 15px;
                                background-color: #f8f9fa;
                                border-top: 1px solid #eee;
                                border-radius: 0 0 12px 12px;
                            }

                            .message {
                                padding: 15px;
                                border-radius: 8px;
                                margin-top: 20px;
                                text-align: center;
                                font-weight: bold;
                            }

                            .success {
                                background-color: #d4edda;
                                color: #155724;
                            }

                            .error {
                                background-color: #f8d7da;
                                color: #721c24;
                            }

                            .back-link {
                                display: inline-block;
                                margin-bottom: 20px;
                                color: #007bff;
                                text-decoration: none;
                                font-weight: bold;
                            }
                        </style>
                    </head>

                    <body>
                        <div class="main-layout">
                            <aside class="sidebar">
                                <a href="pagina.jsp" class="back-link">&larr; Volver al Menú Principal</a>
                                <div class="form-container">
                                    <h2>Registrar Mesa</h2>
                                    <form action="gestionMesas.jsp" method="POST">
                                        <input type="hidden" name="accion" value="agregar">
                                        <div class="form-group"><label for="numero_mesa">Número/Nombre:</label><input
                                                type="text" id="numero_mesa" name="numero_mesa" required></div>
                                        <div class="form-group"><label for="capacidad">Capacidad:</label><input
                                                type="number" id="capacidad" name="capacidad" required min="1"></div>
                                        <button type="submit" class="btn">Agregar Mesa</button>
                                    </form>
                                </div>
                                <% if (!mensaje.isEmpty()) { out.println(mensaje); } %>
                            </aside>

                            <main class="content">
                                <h2>Salón de Mesas</h2>
                                <div class="mesas-grid">
                                    <% for (MesaDTO mesa : listaMesas) { if (mesa.getId_mesa_padre()==null) { int
                                        capacidadTotal=mesa.getCapacidad(); List<MesaDTO> mesasHijas = new
                                        java.util.ArrayList<>();
                                            for (MesaDTO hija : listaMesas) {
                                            if (hija.getId_mesa_padre() != null &&
                                            hija.getId_mesa_padre().equals(mesa.getId_mesa())) {
                                            capacidadTotal += hija.getCapacidad();
                                            mesasHijas.add(hija);
                                            }
                                            }
                                            %>
                                            <div class="mesa-card">
                                                <div class="mesa-header">
                                                    <h3>
                                                        <%= mesa.getNumero_mesa() %>
                                                    </h3>
                                                </div>
                                                <div class="mesa-body">
                                                    <p>Capacidad: <%= capacidadTotal %> personas</p>
                                                    <p><span class="status-badge <%= mesa.getEstado() == 'L' ? "
                                                            status-libre" : "status-ocupada" %>"><%=
                                                                mesa.getEstadoDescripcion() %></span></p>

                                                    <% if (!mesasHijas.isEmpty()) { %>
                                                        <div class="mesas-unidas">
                                                            <strong>Mesas unidas:</strong>
                                                            <% for (MesaDTO hija : mesasHijas) { %>
                                                                <p>
                                                                    <span>+ <%= hija.getNumero_mesa() %></span>
                                                                    <% if (mesa.getEstado()=='L' ) { %>
                                                                        <a href="gestionMesas.jsp?accion=desvincular&id_mesa_hija=<%= hija.getId_mesa() %>"
                                                                            class="btn-unjoin">Desunir</a>
                                                                        <% } %>
                                                                </p>
                                                                <% } %>
                                                        </div>
                                                        <% } %>
                                                </div>

                                                <% if (mesa.getEstado()=='L' ) { %>
                                                    <div class="union-form">
                                                        <form action="gestionMesas.jsp" method="POST">
                                                            <input type="hidden" name="accion" value="unir">
                                                            <input type="hidden" name="id_mesa_padre"
                                                                value="<%= mesa.getId_mesa() %>">
                                                            <div class="form-group">
                                                                <label for="mesa_hija_<%= mesa.getId_mesa() %>">Unir
                                                                    con:</label>
                                                                <select name="id_mesa_hija"
                                                                    id="mesa_hija_<%= mesa.getId_mesa() %>"
                                                                    onchange="this.form.submit()">
                                                                    <option value="0">-- Seleccionar --</option>
                                                                    <% for (MesaDTO potencialHija : listaMesas) { if
                                                                        (potencialHija.getId_mesa_padre()==null &&
                                                                        potencialHija.getId_mesa() !=mesa.getId_mesa()
                                                                        && potencialHija.getEstado()=='L' ) { %>
                                                                        <option
                                                                            value="<%= potencialHija.getId_mesa() %>">
                                                                            <%= potencialHija.getNumero_mesa() %>
                                                                        </option>
                                                                        <% } } %>
                                                                </select>
                                                            </div>
                                                        </form>
                                                    </div>
                                                    <% } %>
                                            </div>
                                            <% } } %>
                                </div>
                            </main>
                        </div>
                    </body>

                    </html>