<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="java.util.List" %>
        <%@ page import="java.time.LocalDateTime" %>
            <%@ page import="java.time.format.DateTimeFormatter" %>
                <%@ page import="Control.PedidoControl" %>
                    <%@ page import="DTO.PedidoDTO" %>
                        <%@ page import="DTO.DetallePedidoDTO" %>
                            <% // Obtener los datos del pedido y sus detalles int idPedido=0; try {
                                idPedido=Integer.parseInt(request.getParameter("id_pedido")); } catch (Exception e) {
                                response.sendRedirect("gestionVentas.jsp"); return; } PedidoControl pedidoControl=new
                                PedidoControl(); PedidoDTO pedido=pedidoControl.obtenerPedidoPorId(idPedido);
                                List<DetallePedidoDTO> detalles = pedidoControl.obtenerDetallesDePedido(idPedido);

                                if (pedido == null || detalles.isEmpty()) {
                                response.sendRedirect("gestionVentas.jsp?error=boleta_invalida");
                                return;
                                }

                                double totalPedido = 0;
                                for (DetallePedidoDTO det : detalles) {
                                totalPedido += det.getSubtotal();
                                }

                                DateTimeFormatter dtf = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss");
                                String fechaHoraActual = LocalDateTime.now().format(dtf);
                                %>
                                <!DOCTYPE html>
                                <html lang="es">

                                <head>
                                    <meta charset="UTF-8">
                                    <title>Boleta de Venta</title>
                                    <style>
                                        @import url('https://fonts.googleapis.com/css2?family=Roboto+Mono:wght@400;700&display=swap');

                                        body {
                                            font-family: 'Roboto Mono', monospace;
                                            background-color: #f4f4f4;
                                            display: flex;
                                            justify-content: center;
                                            align-items: flex-start;
                                            padding: 20px;
                                            margin: 0;
                                        }

                                        .boleta-container {
                                            width: 320px;
                                            background: #fff;
                                            padding: 25px;
                                            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
                                        }

                                        .header {
                                            text-align: center;
                                            margin-bottom: 20px;
                                        }

                                        .header h2 {
                                            margin: 0;
                                            font-size: 1.5em;
                                        }

                                        .header p {
                                            margin: 2px 0;
                                            font-size: 0.9em;
                                        }

                                        .info-cliente,
                                        .info-pedido {
                                            margin-bottom: 15px;
                                            font-size: 0.9em;
                                        }

                                        .info-cliente p,
                                        .info-pedido p {
                                            margin: 4px 0;
                                        }

                                        .info-cliente strong,
                                        .info-pedido strong {
                                            display: inline-block;
                                            width: 80px;
                                        }

                                        table {
                                            width: 100%;
                                            border-collapse: collapse;
                                            font-size: 0.9em;
                                        }

                                        th,
                                        td {
                                            padding: 5px 0;
                                            border-bottom: 1px dashed #ccc;
                                        }

                                        th {
                                            text-align: left;
                                            border-bottom: 1px solid #000;
                                        }

                                        td.cantidad,
                                        th.cantidad {
                                            text-align: center;
                                        }

                                        td.precio,
                                        th.precio {
                                            text-align: right;
                                        }

                                        .total-section {
                                            margin-top: 15px;
                                            text-align: right;
                                        }

                                        .total-section p {
                                            font-size: 1.2em;
                                            font-weight: bold;
                                            margin: 5px 0;
                                        }

                                        .footer {
                                            text-align: center;
                                            margin-top: 25px;
                                            font-size: 0.9em;
                                        }

                                        .acciones {
                                            text-align: center;
                                            margin-top: 20px;
                                            padding-top: 20px;
                                            border-top: 1px solid #ccc;
                                        }

                                        .btn {
                                            background-color: #007bff;
                                            color: white;
                                            padding: 10px 20px;
                                            border: none;
                                            border-radius: 8px;
                                            cursor: pointer;
                                            text-decoration: none;
                                            font-size: 1em;
                                            font-weight: 600;
                                            font-family: system-ui, sans-serif;
                                        }

                                        @media print {
                                            body {
                                                background-color: #fff;
                                            }

                                            .acciones {
                                                display: none;
                                            }

                                            .boleta-container {
                                                box-shadow: none;
                                                margin: 0;
                                                padding: 0;
                                            }
                                        }
                                    </style>
                                </head>

                                <body>
                                    <div class="boleta-container">
                                        <div class="header">
                                            <h2>RESTAURANTE</h2>
                                            <p>RUC: 20123456789</p>
                                        </div>

                                        <div class="info-pedido">
                                            <p><strong>Mesa:</strong>
                                                <%= pedido.getId_mesa() %>
                                            </p>
                                            <p><strong>Fecha:</strong>
                                                <%= fechaHoraActual %>
                                            </p>
                                        </div>

                                        <div class="info-cliente">
                                            <p><strong>DNI Cliente:</strong>
                                                <%= pedido.getDni_cliente() %>
                                            </p>
                                        </div>

                                        <table>
                                            <thead>
                                                <tr>
                                                    <th class="cantidad">Cant.</th>
                                                    <th>Descripción</th>
                                                    <th class="precio">Subtotal</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% for (DetallePedidoDTO detalle : detalles) { %>
                                                    <tr>
                                                        <td class="cantidad">
                                                            <%= detalle.getCantidad() %>
                                                        </td>
                                                        <td>
                                                            <%= detalle.getNombre_producto() %>
                                                        </td>
                                                        <td class="precio">S/ <%= String.format("%.2f",
                                                                detalle.getSubtotal()) %>
                                                        </td>
                                                    </tr>
                                                    <% } %>
                                            </tbody>
                                        </table>

                                        <div class="total-section">
                                            <p>TOTAL: S/ <%= String.format("%.2f", totalPedido) %>
                                            </p>
                                        </div>

                                        <div class="footer">
                                            <p>¡Gracias por su preferencia!</p>
                                        </div>

                                        <div class="acciones">
                                            <button class="btn" onclick="window.print()">Imprimir Boleta</button>
                                            <a href="gestionPagos.jsp" class="btn"
                                                style="background-color: #6c757d; margin-left: 10px;">Ventas</a>
                                        </div>
                                    </div>
                                </body>

                                </html>