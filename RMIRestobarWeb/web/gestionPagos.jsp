<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="java.util.List, java.text.SimpleDateFormat" %>
        <%@ page import="Control.PagoControl" %>
            <%@ page import="DTO.PagoDTO" %>

                <% String dniBusqueda=request.getParameter("dniBusqueda"); PagoControl pagoControl=new PagoControl();
                    List<PagoDTO> listaPagos;


                    if (dniBusqueda != null && !dniBusqueda.trim().isEmpty()) {
                    listaPagos = pagoControl.buscarPagosPorDNI(dniBusqueda);
                    } else {

                    listaPagos = pagoControl.listarTodosLosPagos();
                    }

                    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");
                    double totalGeneral = 0;
                    %>
                    <!DOCTYPE html>
                    <html lang="es">

                    <head>
                        <meta charset="UTF-8">
                        <title>Reporte de Ventas</title>
                        <style>
                            body {
                                font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, 'Open Sans', 'Helvetica Neue', sans-serif;
                                background-color: #f0f2f5;
                                margin: 0;
                                padding: 20px;
                            }

                            .container {
                                max-width: 1200px;
                                margin: auto;
                            }

                            h1,
                            h2 {
                                color: #1a2c4e;
                                text-align: center;
                            }

                            .back-link {
                                display: inline-block;
                                margin-bottom: 20px;
                                color: #007bff;
                                text-decoration: none;
                                font-weight: bold;
                                font-size: 1.1em;
                            }


                            .search-container {
                                background-color: #fff;
                                padding: 20px;
                                border-radius: 12px;
                                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
                                margin-bottom: 30px;
                                display: flex;
                                justify-content: center;
                                align-items: center;
                                gap: 15px;
                            }

                            .search-container input[type="text"] {
                                padding: 12px 18px;
                                border-radius: 8px;
                                border: 1px solid #ddd;
                                width: 350px;
                                font-size: 1em;
                                transition: box-shadow 0.2s;
                            }

                            .search-container input[type="text"]:focus {
                                outline: none;
                                box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.25);
                                border-color: #007bff;
                            }

                            .search-container button {
                                padding: 12px 30px;
                                border-radius: 8px;
                                border: none;
                                background-color: #6f42c1;
                                color: white;
                                font-weight: bold;
                                font-size: 1em;
                                cursor: pointer;
                                transition: background-color 0.2s;
                            }

                            .search-container button:hover {
                                background-color: #5a37a0;
                            }

                            .ventas-grid {
                                display: grid;
                                grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
                                gap: 25px;
                            }

                            .venta-card {
                                background: #fff;
                                border-radius: 12px;
                                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
                                overflow: hidden;
                                display: flex;
                                flex-direction: column;
                            }

                            .venta-header {
                                background-color: #6f42c1;
                                color: white;
                                padding: 15px;
                                display: flex;
                                justify-content: space-between;
                                align-items: center;
                            }

                            .venta-header h3 {
                                margin: 0;
                                font-size: 1.2em;
                            }

                            .venta-header .monto {
                                font-size: 1.4em;
                                font-weight: bold;
                            }

                            .venta-body {
                                padding: 20px;
                                flex-grow: 1;
                            }

                            .venta-body p {
                                margin: 0 0 10px;
                                color: #555;
                            }

                            .venta-body strong {
                                color: #333;
                            }

                            .venta-footer {
                                background-color: #f8f9fa;
                                padding: 15px;
                                text-align: center;
                                border-top: 1px solid #eee;
                            }

                            .btn-detalle {
                                display: inline-block;
                                background-color: #007bff;
                                color: white;
                                padding: 10px 25px;
                                border-radius: 8px;
                                text-decoration: none;
                                font-weight: bold;
                                transition: background-color 0.2s;
                            }

                            .btn-detalle:hover {
                                background-color: #0056b3;
                            }

                            .summary-card {
                                background: #1a2c4e;
                                color: white;
                                padding: 20px;
                                border-radius: 12px;
                                text-align: center;
                                margin-top: 30px;
                            }

                            .summary-card h2 {
                                color: white;
                            }

                            .summary-card .total-monto {
                                font-size: 2.5em;
                                font-weight: bold;
                            }

                            .no-results {
                                text-align: center;
                                grid-column: 1 / -1;
                                color: #555;
                                font-size: 1.2em;
                                padding: 40px;
                                background-color: #fff;
                                border-radius: 12px;
                            }
                        </style>
                    </head>

                    <body>
                        <div class="container">
                            <a href="pagina.jsp" class="back-link">&larr; Volver al Menú Principal</a>
                            <h1>Reporte de Ventas</h1>


                            <div class="search-container">
                                <form action="gestionPagos.jsp" method="get"
                                    style="display: flex; gap: 15px; width: 100%; justify-content: center;">

                                    <input type="text" id="dniInput" name="dniBusqueda"
                                        placeholder="Buscar por DNI del Cliente..."
                                        value="<%= (dniBusqueda != null) ? dniBusqueda : "" %>" maxlength="8"
                                        oninput="this.value = this.value.replace(/[^0-9]/g, '')">
                                    <button type="submit">Buscar</button>
                                </form>
                            </div>

                            <div class="ventas-grid">
                                <% if (listaPagos.isEmpty()) { %>
                                    <div class="no-results">
                                        <p>No se encontraron ventas<%=(dniBusqueda !=null &&
                                                !dniBusqueda.trim().isEmpty()) ? " para el DNI: <strong>" + dniBusqueda
                                                + "</strong>" : "" %>.</p>
                                    </div>
                                    <% } else { for (PagoDTO pago : listaPagos) { totalGeneral
                                        +=pago.getMonto().doubleValue(); %>
                                        <div class="venta-card">
                                            <div class="venta-header">
                                                <h3>Venta #<%= pago.getId_pago() %>
                                                </h3>
                                                <span class="monto">S/ <%= String.format("%.2f", pago.getMonto()) %>
                                                        </span>
                                            </div>
                                            <div class="venta-body">
                                                <p><strong>Fecha:</strong>
                                                    <%= sdf.format(pago.getFecha_pago()) %>
                                                </p>
                                                <p><strong>Mesa:</strong>
                                                    <%= pago.getNumero_mesa() %>
                                                </p>
                                                <p><strong>Método:</strong>
                                                    <%= pago.getNombre_metodo_pago() %>
                                                </p>
                                                <p><strong>DNI Cliente:</strong>
                                                    <%= pago.getDni_cliente() %>
                                                </p>
                                            </div>
                                            <div class="venta-footer">
                                                <a href="boleta.jsp?id_pedido=<%= pago.getId_pedido() %>"
                                                    class="btn-detalle">Ver Detalle</a>
                                            </div>
                                        </div>
                                        <% } } %>
                            </div>

                            <div class="summary-card">
                                < <h2>Total de Ventas <%=(dniBusqueda !=null && !dniBusqueda.trim().isEmpty())
                                        ? "Filtradas" : "Generales" %>
                                        </h2>
                                        <p class="total-monto">S/ <%= String.format("%.2f", totalGeneral) %>
                                        </p>
                            </div>
                        </div>

                    </body>

                    </html>