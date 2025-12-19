<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="java.util.List, java.util.Enumeration" %>
        <%@ page import="Control.*" %>
            <%@ page import="DTO.*" %>
                <% // Lógica para inicializar el ID de la mesa y las DAOs int idMesa=0; try {
                    idMesa=Integer.parseInt(request.getParameter("id_mesa")); } catch (Exception e) {
                    response.sendRedirect("gestionPedidos.jsp"); return; } PedidoControl pedidoControl=new
                    PedidoControl(); ProductoControl productoControl=new ProductoControl(); MetodoPagoControl
                    metodoPagoControl=new MetodoPagoControl(); CategoriaControl categoriaControl=new CategoriaControl();
                    String mensaje="" ; String accion=request.getParameter("accion"); // Variable para mantener el DNI
                    en la vista entre recargas String dniTemporal=request.getParameter("dni_cliente_temp"); if
                    (request.getMethod().equalsIgnoreCase("POST")) { if ("agregar_producto".equals(accion)) { try { int
                    idPedido=Integer.parseInt(request.getParameter("id_pedido")); int
                    idProducto=Integer.parseInt(request.getParameter("id_producto")); int
                    cantidad=Integer.parseInt(request.getParameter("cantidad")); double
                    precio=Double.parseDouble(request.getParameter("precio_venta")); if (idProducto> 0 &&
                    pedidoControl.agregarProductoAPedido(idPedido, idProducto, cantidad, precio)) {
                    mensaje = "<div class='message success'>Producto agregado.</div>";
                    } else {
                    mensaje = "<div class='message error'>Error al agregar. Seleccione un producto válido.</div>";
                    }
                    } catch (Exception e) {
                    mensaje = "<div class='message error'>Datos inválidos para agregar producto.</div>";
                    }
                    } else if ("actualizar_cantidades".equals(accion)) {
                    boolean todoOk = true;
                    Enumeration<String> parameterNames = request.getParameterNames();
                        while (parameterNames.hasMoreElements()) {
                        String paramName = parameterNames.nextElement();
                        if (paramName.startsWith("cantidad_")) {
                        try {
                        int idDetalle = Integer.parseInt(paramName.substring("cantidad_".length()));
                        int nuevaCantidad = Integer.parseInt(request.getParameter(paramName));
                        if (!pedidoControl.actualizarCantidadProducto(idDetalle, nuevaCantidad)) {
                        todoOk = false;
                        }
                        } catch (NumberFormatException e) {
                        todoOk = false;
                        }
                        }
                        }
                        if (todoOk) {
                        mensaje = "<div class='message success'>Cantidades actualizadas.</div>";
                        } else {
                        mensaje = "<div class='message error'>Error al actualizar cantidades.</div>";
                        }
                        } else if ("confirmar".equals(accion)) {
                        try {
                        int idPedidoConfirmar = Integer.parseInt(request.getParameter("id_pedido"));
                        String dni = request.getParameter("dni_cliente");

                        if (dni != null && dni.trim().matches("\\d{8}")) {
                        if (pedidoControl.confirmarPedidoYocuparMesa(idPedidoConfirmar, idMesa, dni.trim())) {
                        mensaje = "<div class='message success'>¡Pedido confirmado!</div>";
                        } else {
                        mensaje = "<div class='message error'>Error al confirmar el pedido.</div>";
                        }
                        } else {
                        mensaje = "<div class='message error'>DNI inválido. Debe contener 8 dígitos.</div>";
                        }
                        } catch (Exception e) {
                        mensaje = "<div class='message error'>Error al procesar la confirmación.</div>";
                        }
                        } else if ("pagar".equals(accion)) {
                        try {
                        int idPedidoPagar = Integer.parseInt(request.getParameter("id_pedido"));
                        int idMetodoPago = Integer.parseInt(request.getParameter("id_metodo_pago"));
                        double monto = Double.parseDouble(request.getParameter("monto_total"));
                        if (pedidoControl.pagarPedidoYLiberarMesa(idPedidoPagar, idMesa, idMetodoPago, monto)) {
                        response.sendRedirect("boleta.jsp?id_pedido=" + idPedidoPagar);
                        return;
                        } else {
                        mensaje = "<div class='message error'>Error al registrar el pago.</div>";
                        }
                        } catch (Exception e) {
                        mensaje = "<div class='message error'>Datos de pago inválidos.</div>";
                        }
                        }
                        } else {
                        if ("quitar_producto".equals(accion)) {
                        int idDetalle = Integer.parseInt(request.getParameter("id_detalle"));
                        if (pedidoControl.eliminarProductoDePedido(idDetalle)) {
                        mensaje = "<div class='message success'>Producto quitado del pedido.</div>";
                        } else {
                        mensaje = "<div class='message error'>No se pudo quitar el producto.</div>";
                        }
                        }
                        else if ("cancelar_pedido".equals(accion)) {
                        try {
                        int idPedidoCancelar = Integer.parseInt(request.getParameter("id_pedido"));
                        if (pedidoControl.cancelarPedidoConfirmado(idPedidoCancelar, idMesa)) {
                        response.sendRedirect("gestionPedidos.jsp?cancelacion=exitosa");
                        return;
                        } else {
                        mensaje = "<div class='message error'>Error al cancelar el pedido.</div>";
                        }
                        } catch (Exception e) {
                        mensaje = "<div class='message error'>Error al procesar la cancelación.</div>";
                        }
                        }
                        }

                        // Lógica para cargar los datos necesarios para completar el pedido
                        PedidoDTO pedido = pedidoControl.obtenerOCrearPedidoActivo(idMesa);

                        List<DetallePedidoDTO> detalles = new java.util.ArrayList<>();
                                List<ProductoDTO> productosDisponibles = new java.util.ArrayList<>();
                                        List<metodoPagoDTO> metodosDePago = new java.util.ArrayList<>();
                                                List<CategoriaProductoDTO> listaCategorias = new java.util.ArrayList<>
                                                        ();
                                                        double totalPedido = 0;
                                                        String estadoPedidoStr = "Desconocido";
                                                        int estadoActual = 0;

                                                        if (pedido == null) {
                                                        mensaje = "<div class='message error'>Error crítico: No se pudo
                                                            obtener o crear el pedido.</div>";
                                                        } else {
                                                        List<DetallePedidoDTO> detTemp =
                                                            pedidoControl.obtenerDetallesDePedido(pedido.getId_pedido());
                                                            if (detTemp != null) detalles = detTemp;
                                                            for(DetallePedidoDTO det : detalles) {
                                                            totalPedido += det.getSubtotal();
                                                            }

                                                            estadoActual = pedido.getId_estado_pedido();
                                                            if(estadoActual == 1) estadoPedidoStr = "Pendiente de
                                                            Confirmación";
                                                            if(estadoActual == 2) estadoPedidoStr = "En Proceso
                                                            (Confirmado)";
                                                            if(estadoActual == 3) estadoPedidoStr = "Entregado y
                                                            Pagado";
                                                            if(estadoActual == 4) estadoPedidoStr = "Cancelado";

                                                            if(estadoActual == 1 || estadoActual == 2) {
                                                            productosDisponibles =
                                                            productoControl.listarProductosActivos();
                                                            listaCategorias = categoriaControl.listarCategorias();
                                                            }
                                                            if (estadoActual == 2) {
                                                            metodosDePago = metodoPagoControl.listarMetodosDePago();
                                                            }
                                                            }
                                                            %>
                                                            <!DOCTYPEhtml>
                                                                <html lang="es">

                                                                <head>
                                                                    <meta charset="UTF-8">
                                                                    <title>Detalle del Pedido - Mesa <%= idMesa %>
                                                                    </title>
                                                                    <style>
                                                                        body {
                                                                            font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, 'Open Sans', 'Helvetica Neue', sans-serif;
                                                                            background-color: #f0f2f5;
                                                                            margin: 0;
                                                                            padding: 20px;
                                                                        }

                                                                        .container {
                                                                            max-width: 800px;
                                                                            margin: auto;
                                                                            background: #fff;
                                                                            padding: 25px 35px;
                                                                            border-radius: 12px;
                                                                            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
                                                                        }

                                                                        h1,
                                                                        h2,
                                                                        h3 {
                                                                            color: #1a2c4e;
                                                                        }

                                                                        h1 {
                                                                            text-align: center;
                                                                        }

                                                                        table {
                                                                            width: 100%;
                                                                            border-collapse: collapse;
                                                                            margin-top: 20px;
                                                                        }

                                                                        th,
                                                                        td {
                                                                            padding: 12px;
                                                                            border-bottom: 1px solid #ddd;
                                                                            text-align: left;
                                                                            vertical-align: middle;
                                                                        }

                                                                        th {
                                                                            background-color: #e9ecef;
                                                                        }

                                                                        .total-row td {
                                                                            font-weight: bold;
                                                                            font-size: 1.2em;
                                                                            border-top: 2px solid #333;
                                                                        }

                                                                        .form-section {
                                                                            margin-top: 30px;
                                                                            padding-top: 20px;
                                                                            border-top: 2px solid #eee;
                                                                        }

                                                                        .form-agregar {
                                                                            display: flex;
                                                                            gap: 15px;
                                                                            align-items: flex-end;
                                                                        }

                                                                        .dni-form {
                                                                            background-color: #f7f7f7;
                                                                            padding: 20px;
                                                                            border-radius: 8px;
                                                                            margin-bottom: 25px;
                                                                        }

                                                                        .form-group {
                                                                            flex-grow: 1;
                                                                        }

                                                                        .form-group label {
                                                                            display: block;
                                                                            margin-bottom: 5px;
                                                                            font-weight: 600;
                                                                        }

                                                                        .form-group select,
                                                                        .form-group input {
                                                                            width: 100%;
                                                                            box-sizing: border-box;
                                                                            padding: 10px;
                                                                            border: 1px solid #ccc;
                                                                            border-radius: 8px;
                                                                            font-size: 1em;
                                                                        }

                                                                        .form-cantidad input {
                                                                            width: 70px;
                                                                            text-align: center;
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
                                                                        }

                                                                        .message {
                                                                            padding: 15px;
                                                                            border-radius: 8px;
                                                                            margin: 20px 0;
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

                                                                        .estado-pedido {
                                                                            text-align: center;
                                                                            font-size: 1.2em;
                                                                            font-weight: bold;
                                                                            padding: 10px;
                                                                            border-radius: 8px;
                                                                            margin-bottom: 20px;
                                                                        }

                                                                        .estado-pendiente {
                                                                            background-color: #fff3cd;
                                                                            color: #856404;
                                                                        }

                                                                        .estado-proceso {
                                                                            background-color: #d1ecf1;
                                                                            color: #0c5460;
                                                                        }

                                                                        .estado-entregado {
                                                                            background-color: #d4edda;
                                                                            color: #155724;
                                                                        }

                                                                        .estado-cancelado {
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

                                                                        .btn-quitar {
                                                                            color: #dc3545;
                                                                            text-decoration: none;
                                                                            font-weight: bold;
                                                                            font-size: 1.5em;
                                                                        }

                                                                        .btn-full {
                                                                            width: 100%;
                                                                            font-size: 1.2em;
                                                                            padding: 15px;
                                                                            margin-top: 20px;
                                                                            border: none;
                                                                            border-radius: 8px;
                                                                            cursor: pointer;
                                                                            color: white;
                                                                            font-weight: bold;
                                                                        }

                                                                        .btn-full:disabled {
                                                                            background-color: #a9a9a9;
                                                                            cursor: not-allowed;
                                                                        }

                                                                        .btn-update {
                                                                            background-color: #007bff;
                                                                        }

                                                                        .btn-confirmar {
                                                                            background-color: #28a745;
                                                                        }

                                                                        .btn-cancelar {
                                                                            background-color: #dc3545;
                                                                        }

                                                                        .btn-pagar-link {
                                                                            background-color: #ffc107;
                                                                            color: #212529;
                                                                        }

                                                                        .btn-pagar-submit {
                                                                            background-color: #28a745;
                                                                        }

                                                                        .action-buttons {
                                                                            margin-top: 30px;
                                                                            padding-top: 20px;
                                                                            border-top: 2px solid #eee;
                                                                            display: flex;
                                                                            justify-content: flex-end;
                                                                            gap: 15px;
                                                                        }
                                                                    </style>
                                                                </head>

                                                                <body>
                                                                    <div class="container">
                                                                        <a href="gestionPedidos.jsp"
                                                                            class="back-link">&larr; Volver a la
                                                                            Selección
                                                                            de Mesas</a>
                                                                        <h1>Pedido de la Mesa <%= idMesa %>
                                                                        </h1>
                                                                        <% if (!mensaje.isEmpty()) {
                                                                            out.println(mensaje); } %>

                                                                            <% if (pedido !=null) { %>
                                                                                <div class="estado-pedido <%= estadoActual == 1 ? "
                                                                                    estado-pendiente" : (estadoActual==2
                                                                                    ? "estado-proceso" :
                                                                                    (estadoActual==3
                                                                                    ? "estado-entregado"
                                                                                    : "estado-cancelado" )) %>">
                                                                                    Estado del Pedido: <strong>
                                                                                        <%= estadoPedidoStr %>
                                                                                    </strong>
                                                                                </div>

                                                                                <% if (estadoActual==1) { %>
                                                                                    <form
                                                                                        action="detallePedido.jsp?id_mesa=<%= idMesa %>"
                                                                                        method="POST"
                                                                                        id="form-confirmacion">
                                                                                        <input type="hidden"
                                                                                            name="accion"
                                                                                            value="confirmar">
                                                                                        <input type="hidden"
                                                                                            name="id_pedido"
                                                                                            value="<%= pedido.getId_pedido() %>">

                                                                                        <div class="dni-form">
                                                                                            <div class="form-group">
                                                                                                <label
                                                                                                    for="dni_cliente">DNI
                                                                                                    del Cliente:</label>
                                                                                                <input type="text"
                                                                                                    id="dni_cliente"
                                                                                                    name="dni_cliente"
                                                                                                    value="<%= (dniTemporal != null) ? dniTemporal : (pedido.getDni_cliente() != null ? pedido.getDni_cliente() : "") %>"
                                                                                                    placeholder="Ingrese 8 dígitos"
                                                                                                    required
                                                                                                    maxlength="8"
                                                                                                    pattern="\d{8}">
                                                                                            </div>
                                                                                        </div>
                                                                                    </form>
                                                                                    <% } else if (estadoActual==2 &&
                                                                                        pedido.getDni_cliente() !=null
                                                                                        &&
                                                                                        !pedido.getDni_cliente().isEmpty())
                                                                                        { %>
                                                                                        <div class="dni-form">
                                                                                            <div class="form-group">
                                                                                                <label>DNI del
                                                                                                    Cliente:</label>
                                                                                                <p
                                                                                                    style="font-weight: bold; font-size: 1.1em; margin: 0; padding-top: 5px;">
                                                                                                    <%= pedido.getDni_cliente()
                                                                                                        %>
                                                                                                </p>
                                                                                            </div>
                                                                                        </div>
                                                                                        <% } %>

                                                                                            <% if (estadoActual==1 ||
                                                                                                estadoActual==2) { %>
                                                                                                <form
                                                                                                    action="detallePedido.jsp?id_mesa=<%= idMesa %>"
                                                                                                    method="POST">
                                                                                                    <input type="hidden"
                                                                                                        name="accion"
                                                                                                        value="actualizar_cantidades">
                                                                                                    <h2>Detalle Actual
                                                                                                    </h2>
                                                                                                    <table>
                                                                                                        <thead>
                                                                                                            <tr>
                                                                                                                <th>Producto
                                                                                                                </th>
                                                                                                                <th>Cantidad
                                                                                                                </th>
                                                                                                                <th>Precio
                                                                                                                </th>
                                                                                                                <th>Subtotal
                                                                                                                </th>
                                                                                                                <th>Quitar
                                                                                                                </th>
                                                                                                            </tr>
                                                                                                        </thead>
                                                                                                        <tbody>
                                                                                                            <% for
                                                                                                                (DetallePedidoDTO
                                                                                                                detalle
                                                                                                                :
                                                                                                                detalles)
                                                                                                                { %>
                                                                                                                <tr>
                                                                                                                    <td>
                                                                                                                        <%= detalle.getNombre_producto()
                                                                                                                            %>
                                                                                                                    </td>
                                                                                                                    <td
                                                                                                                        class="form-cantidad">
                                                                                                                        <input
                                                                                                                            type="number"
                                                                                                                            name="cantidad_<%= detalle.getId_detalle() %>"
                                                                                                                            value="<%= detalle.getCantidad() %>"
                                                                                                                            min="0">
                                                                                                                    </td>
                                                                                                                    <td>S/
                                                                                                                        <%= String.format("%.2f",
                                                                                                                            detalle.getPrecio_unitario())
                                                                                                                            %>
                                                                                                                    </td>
                                                                                                                    <td>S/
                                                                                                                        <%= String.format("%.2f",
                                                                                                                            detalle.getSubtotal())
                                                                                                                            %>
                                                                                                                    </td>
                                                                                                                    <td><a href="detallePedido.jsp?id_mesa=<%= idMesa %>&accion=quitar_producto&id_detalle=<%= detalle.getId_detalle() %>"
                                                                                                                            class="btn-quitar"
                                                                                                                            title="Quitar">&times;</a>
                                                                                                                    </td>
                                                                                                                </tr>
                                                                                                                <% } %>
                                                                                                                    <tr
                                                                                                                        class="total-row">
                                                                                                                        <td
                                                                                                                            colspan="4">
                                                                                                                            TOTAL
                                                                                                                        </td>
                                                                                                                        <td>S/
                                                                                                                            <%= String.format("%.2f",
                                                                                                                                totalPedido)
                                                                                                                                %>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                        </tbody>
                                                                                                    </table>
                                                                                                    <% if
                                                                                                        (!detalles.isEmpty())
                                                                                                        { %>
                                                                                                        <div
                                                                                                            style="text-align: right; margin-top: 20px;">
                                                                                                            <button
                                                                                                                type="submit"
                                                                                                                class="btn btn-update">Actualizar
                                                                                                                Cantidades</button>
                                                                                                        </div>
                                                                                                        <% } %>
                                                                                                </form>

                                                                                                <div
                                                                                                    class="form-section">
                                                                                                    <h3>Añadir Producto
                                                                                                    </h3>
                                                                                                    <form
                                                                                                        action="detallePedido.jsp?id_mesa=<%= idMesa %>"
                                                                                                        method="POST"
                                                                                                        class="form-agregar"
                                                                                                        id="form-agregar-producto">
                                                                                                        <input
                                                                                                            type="hidden"
                                                                                                            name="accion"
                                                                                                            value="agregar_producto">
                                                                                                        <input
                                                                                                            type="hidden"
                                                                                                            name="id_pedido"
                                                                                                            value="<%= pedido.getId_pedido() %>">
                                                                                                        <div class="form-group"
                                                                                                            style="flex-basis: 50%;">
                                                                                                            <label
                                                                                                                for="id_producto">Producto:</label><select
                                                                                                                name="id_producto"
                                                                                                                id="id_producto"
                                                                                                                required
                                                                                                                onchange="updatePrice(this)">
                                                                                                                <option
                                                                                                                    value="">
                                                                                                                    --
                                                                                                                    Seleccionar
                                                                                                                    --
                                                                                                                </option>
                                                                                                                <% for(CategoriaProductoDTO
                                                                                                                    c :
                                                                                                                    listaCategorias){
                                                                                                                    %>
                                                                                                                    <optgroup
                                                                                                                        label="--- <%= c.getNombre_categoria().toUpperCase() %> ---">
                                                                                                                        <% for(ProductoDTO
                                                                                                                            p
                                                                                                                            :
                                                                                                                            productosDisponibles){
                                                                                                                            %>
                                                                                                                            <% if(p.getId_categoria()==c.getId_categoria()){
                                                                                                                                %>
                                                                                                                                <option
                                                                                                                                    value="<%= p.getId_producto() %>"
                                                                                                                                    data-precio="<%= p.getPrecio_venta() %>">
                                                                                                                                    <%= p.getNombre_producto()
                                                                                                                                        %>
                                                                                                                                </option>
                                                                                                                                <% }
                                                                                                                                    %>
                                                                                                                                    <% }
                                                                                                                                        %>
                                                                                                                    </optgroup>
                                                                                                                    <% }
                                                                                                                        %>
                                                                                                            </select>
                                                                                                        </div>
                                                                                                        <input
                                                                                                            type="hidden"
                                                                                                            name="precio_venta"
                                                                                                            id="precio_venta">
                                                                                                        <div class="form-group"
                                                                                                            style="flex-basis: 20%;">
                                                                                                            <label
                                                                                                                for="cantidad">Cant:</label><input
                                                                                                                type="number"
                                                                                                                name="cantidad"
                                                                                                                id="cantidad"
                                                                                                                value="1"
                                                                                                                min="1"
                                                                                                                required>
                                                                                                        </div>
                                                                                                        <button
                                                                                                            type="submit"
                                                                                                            class="btn">Agregar</button>
                                                                                                    </form>
                                                                                                </div>
                                                                                                <% } %>

                                                                                                    <% if
                                                                                                        (estadoActual==3
                                                                                                        ||
                                                                                                        estadoActual==4)
                                                                                                        { %>
                                                                                                        <h2>Detalle
                                                                                                            Final
                                                                                                            del Pedido
                                                                                                        </h2>
                                                                                                        <table>
                                                                                                            <thead>
                                                                                                                <tr>
                                                                                                                    <th>Producto
                                                                                                                    </th>
                                                                                                                    <th>Cantidad
                                                                                                                    </th>
                                                                                                                    <th>Precio
                                                                                                                        Unit.
                                                                                                                    </th>
                                                                                                                    <th>Subtotal
                                                                                                                    </th>
                                                                                                                </tr>
                                                                                                            </thead>
                                                                                                            <tbody>
                                                                                                                <% for
                                                                                                                    (DetallePedidoDTO
                                                                                                                    detalle
                                                                                                                    :
                                                                                                                    detalles)
                                                                                                                    { %>
                                                                                                                    <tr>
                                                                                                                        <td>
                                                                                                                            <%= detalle.getNombre_producto()
                                                                                                                                %>
                                                                                                                        </td>
                                                                                                                        <td>
                                                                                                                            <%= detalle.getCantidad()
                                                                                                                                %>
                                                                                                                        </td>
                                                                                                                        <td>S/
                                                                                                                            <%= String.format("%.2f",
                                                                                                                                detalle.getPrecio_unitario())
                                                                                                                                %>
                                                                                                                        </td>
                                                                                                                        <td>S/
                                                                                                                            <%= String.format("%.2f",
                                                                                                                                detalle.getSubtotal())
                                                                                                                                %>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                    <% }
                                                                                                                        %>
                                                                                                                        <tr
                                                                                                                            class="total-row">
                                                                                                                            <td
                                                                                                                                colspan="3">
                                                                                                                                TOTAL
                                                                                                                            </td>
                                                                                                                            <td>S/
                                                                                                                                <%= String.format("%.2f",
                                                                                                                                    totalPedido)
                                                                                                                                    %>
                                                                                                                            </td>
                                                                                                                        </tr>
                                                                                                            </tbody>
                                                                                                        </table>
                                                                                                        <% } %>

                                                                                                            <% if
                                                                                                                (estadoActual==1)
                                                                                                                { %>
                                                                                                                <button
                                                                                                                    type="submit"
                                                                                                                    form="form-confirmacion"
                                                                                                                    id="btn-confirmar"
                                                                                                                    class="btn-full btn-confirmar">
                                                                                                                    Confirmar
                                                                                                                    Pedido
                                                                                                                </button>
                                                                                                                <% } %>

                                                                                                                    <% if
                                                                                                                        (estadoActual==2)
                                                                                                                        {
                                                                                                                        %>
                                                                                                                        <div
                                                                                                                            class="action-buttons">
                                                                                                                            <a href="detallePedido.jsp?id_mesa=<%= idMesa %>&accion=cancelar_pedido&id_pedido=<%= pedido.getId_pedido() %>"
                                                                                                                                class="btn btn-cancelar"
                                                                                                                                onclick="return confirm('¿Estás seguro de CANCELAR este pedido por completo? Esta acción liberará la mesa.');">Cancelar
                                                                                                                                Pedido</a>

                                                                                                                        </div>
                                                                                                                        <div id="pago"
                                                                                                                            class="form-section">
                                                                                                                            <h2>Registrar
                                                                                                                                Pago
                                                                                                                            </h2>
                                                                                                                            <form
                                                                                                                                action="detallePedido.jsp?id_mesa=<%= idMesa %>"
                                                                                                                                method="POST">
                                                                                                                                <input
                                                                                                                                    type="hidden"
                                                                                                                                    name="accion"
                                                                                                                                    value="pagar">
                                                                                                                                <input
                                                                                                                                    type="hidden"
                                                                                                                                    name="id_pedido"
                                                                                                                                    value="<%= pedido.getId_pedido() %>">
                                                                                                                                <input
                                                                                                                                    type="hidden"
                                                                                                                                    name="monto_total"
                                                                                                                                    value="<%= totalPedido %>">
                                                                                                                                <div
                                                                                                                                    class="form-group">
                                                                                                                                    <label
                                                                                                                                        for="id_metodo_pago">Método
                                                                                                                                        de
                                                                                                                                        Pago:</label><select
                                                                                                                                        name="id_metodo_pago"
                                                                                                                                        id="id_metodo_pago"
                                                                                                                                        required>
                                                                                                                                        <% for
                                                                                                                                            (metodoPagoDTO
                                                                                                                                            metodo
                                                                                                                                            :
                                                                                                                                            metodosDePago)
                                                                                                                                            {
                                                                                                                                            %>
                                                                                                                                            <option
                                                                                                                                                value="<%= metodo.getId_metodo_pago() %>">
                                                                                                                                                <%= metodo.getNombre_pago()
                                                                                                                                                    %>
                                                                                                                                            </option>
                                                                                                                                            <% }
                                                                                                                                                %>
                                                                                                                                    </select>
                                                                                                                                </div>
                                                                                                                                <button
                                                                                                                                    type="submit"
                                                                                                                                    class="btn-full btn-pagar-submit">Pagar
                                                                                                                                    S/
                                                                                                                                    <%= String.format("%.2f",
                                                                                                                                        totalPedido)
                                                                                                                                        %>
                                                                                                                                </button>
                                                                                                                            </form>
                                                                                                                        </div>
                                                                                                                        <% }
                                                                                                                            %>

                                                                                                                            <% }
                                                                                                                                %>
                                                                    </div>
                                                                    <script>
                                                                        // Para actualizar el precio de venta al seleccionar un producto mas
                                                                        function updatePrice(selectElement) {
                                                                            const selectedOption = selectElement.options[selectElement.selectedIndex];
                                                                            const precio = selectedOption.getAttribute('data-precio') || '0';
                                                                            document.getElementById('precio_venta').value = precio;
                                                                        }

                                                                        document.addEventListener("DOMContentLoaded", function () {
                                                                            const productSelect = document.getElementById('id_producto');
                                                                            if (productSelect) {
                                                                                updatePrice(productSelect);
                                                                            }

                                                                            // Lógica para mantener el DNI del cliente y validar el formulario de confirmación
                                                                            const dniInput = document.getElementById('dni_cliente');
                                                                            const btnConfirmar = document.getElementById('btn-confirmar');
                                                                            const formAgregar = document.getElementById('form-agregar-producto');
                                                                            const tieneDetalles = "<%= !detalles.isEmpty() %>" === "true";

                                                                            function validarYActualizar() {
                                                                                // Habilita o deshabilita el botón de confirmar
                                                                                if (btnConfirmar) {
                                                                                    const dniValido = /^\d{8}$/.test(dniInput.value.trim());
                                                                                    btnConfirmar.disabled = !(dniValido && tieneDetalles);
                                                                                }

                                                                                // Actualiza la URL del formulario de agregar producto para que el dni siga asignado
                                                                                if (formAgregar) {
                                                                                    const originalAction = "<%= request.getContextPath() %>/detallePedido.jsp?id_mesa=<%= idMesa %>";
                                                                                    const url = new URL(originalAction, window.location.origin);
                                                                                    if (dniInput.value.trim().length > 0) {
                                                                                        url.searchParams.set('dni_cliente_temp', dniInput.value);
                                                                                    }
                                                                                    formAgregar.action = url.toString();
                                                                                }
                                                                            }

                                                                            if (dniInput) {
                                                                                dniInput.addEventListener('input', validarYActualizar);
                                                                            }

                                                                            // Llama a la función de validación al cargar la página para establecer el estado inicial
                                                                            validarYActualizar();
                                                                        });
                                                                    </script>
                                                                </body>

                                                                </html>