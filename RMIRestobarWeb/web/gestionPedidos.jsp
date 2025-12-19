<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="java.util.List" %>
        <%@ page import="Control.MesaControl" %>
            <%@ page import="DTO.MesaDTO" %>
                <% MesaControl mesaControl=new MesaControl(); List<MesaDTO> listaMesas = mesaControl.listarMesas();
                    %>
                    <!DOCTYPE html>
                    <html lang="es">

                    <head>
                        <meta charset="UTF-8">
                        <title>Gestión de Pedidos</title>
                        <style>
                            body {
                                font-family: system-ui, sans-serif;
                                background-color: #f0f2f5;
                                margin: 0;
                                padding: 20px;
                            }

                            .container {
                                max-width: 1200px;
                                margin: auto;
                            }

                            h1 {
                                color: #1a2c4e;
                                text-align: center;
                            }

                            .mesas-grid {
                                display: grid;
                                grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
                                gap: 25px;
                            }

                            .mesa-card {
                                background: #fff;
                                border-radius: 12px;
                                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
                                padding: 20px;
                                text-align: center;
                                border-top: 5px solid;
                            }

                            .mesa-card.libre {
                                border-color: #28a745;
                            }

                            .mesa-card.ocupada {
                                border-color: #dc3545;
                            }

                            .mesa-card h3 {
                                margin-top: 0;
                            }

                            .btn-pedido {
                                display: inline-block;
                                margin-top: 20px;
                                background-color: #17a2b8;
                                color: white;
                                padding: 12px 25px;
                                border-radius: 8px;
                                text-decoration: none;
                                font-weight: bold;
                            }

                            /* ESTILO AÑADIDO */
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
                        <div class="container">

                            <a href="pagina.jsp" class="back-link">&larr; Volver al Menú Principal</a>

                            <h1>Seleccionar Mesa para Gestionar Pedido</h1>
                            <div class="mesas-grid">
                                <% for (MesaDTO mesa : listaMesas) { // Esta lógica es para no mostrar las mesas que
                                    están unidas a otra boolean esMesaHija=false; if (mesa.getId_mesa_padre() !=null) {
                                    for (MesaDTO m : listaMesas) { if (m.getId_mesa()==mesa.getId_mesa_padre()) {
                                    esMesaHija=true; break; } } } if (!esMesaHija) { int
                                    capacidadTotal=mesa.getCapacidad(); for (MesaDTO hija : listaMesas) { if
                                    (hija.getId_mesa_padre() !=null && hija.getId_mesa_padre()==mesa.getId_mesa()) {
                                    capacidadTotal +=hija.getCapacidad(); } } %>
                                    <div class="mesa-card <%= mesa.getEstado() == 'L' ? " libre" : "ocupada" %>">
                                        <h3>
                                            <%= mesa.getNumero_mesa() %>
                                        </h3>
                                        <p>Capacidad Total: <%= capacidadTotal %> personas</p>
                                        <a href="detallePedido.jsp?id_mesa=<%= mesa.getId_mesa() %>"
                                            class="btn-pedido">Gestionar Pedido</a>
                                    </div>
                                    <% } } %>
                            </div>
                        </div>
                    </body>

                    </html>