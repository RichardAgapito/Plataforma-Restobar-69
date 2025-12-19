<%@page import="DTO.CategoriaProductoDTO"%>
<%@page import="Control.CategoriaControl"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="Control.ProductoControl"%>
<%@page import="DTO.ProductoDTO"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%

    ProductoControl productoControl = new ProductoControl();
    CategoriaControl categoriaControl = new CategoriaControl();
    String accion = request.getParameter("accion");
    String mensaje = "";
    ProductoDTO productoAEditar = null;

    // Agregar y actualizar productos 
    if (request.getMethod().equalsIgnoreCase("POST")) {
        if ("agregar".equalsIgnoreCase(accion)) {
            ProductoDTO p = new ProductoDTO();
            p.setNombre_producto(request.getParameter("nombre_producto"));
            p.setPrecio_venta(new BigDecimal(request.getParameter("precio_venta")));
            p.setId_categoria(Integer.parseInt(request.getParameter("id_categoria")));
            p.setStock(Integer.parseInt(request.getParameter("stock")));
            p.setDisponibilidad(request.getParameter("disponibilidad") != null);

            if (productoControl.agregarProducto(p)) {
                mensaje = "<div class='message success'>Producto agregado correctamente.</div>";
            } else {
                mensaje = "<div class='message error'>Error al agregar. ¿Nombre duplicado?</div>";
            }
        } else if ("actualizar".equalsIgnoreCase(accion)) {
            ProductoDTO p = new ProductoDTO();
            p.setId_producto(Integer.parseInt(request.getParameter("id_producto")));
            p.setNombre_producto(request.getParameter("nombre_producto"));
            p.setPrecio_venta(new BigDecimal(request.getParameter("precio_venta")));
            p.setId_categoria(Integer.parseInt(request.getParameter("id_categoria")));
            p.setStock(Integer.parseInt(request.getParameter("stock")));
            p.setDisponibilidad(request.getParameter("disponibilidad") != null);

            if (productoControl.actualizarProducto(p)) {
                mensaje = "<div class='message success'>Producto actualizado correctamente.</div>";
            } else {
                mensaje = "<div class='message error'>Error al actualizar el producto.</div>";
            }
        }
    } else {
        // Eliminar y seleccionar el producto a editar
        if ("eliminar".equalsIgnoreCase(accion)) {
            int idEliminar = Integer.parseInt(request.getParameter("id"));
            if (productoControl.eliminarProducto(idEliminar)) {
                mensaje = "<div class='message success'>Producto eliminado.</div>";
            } else {
                mensaje = "<div class='message error'>Error al eliminar el producto.</div>";
            }
        } else if ("editar".equalsIgnoreCase(accion)) {
            int idEditar = Integer.parseInt(request.getParameter("id"));
            productoAEditar = productoControl.buscarPorId(idEditar);
        }
    }

    // --- OBTENER DATOS PARA MOSTRAR EN LA PÁGINA ---
    List<ProductoDTO> listaProductos = productoControl.listarProductos();
    List<CategoriaProductoDTO> listaCategorias = categoriaControl.listarCategorias();
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Gestión de Productos</title>
    <style>
        body { font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, 'Open Sans', 'Helvetica Neue', sans-serif; background-color: #f0f2f5; margin: 0; padding: 20px; }
        .container { max-width: 1200px; margin: 0 auto; }
        h1, h2, h3 { color: #1a2c4e; }
        h1 { text-align: center; }
        .header-with-button { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .btn-carta { background-color: #6f42c1; color: white; padding: 10px 20px; border-radius: 8px; text-decoration: none; font-weight: bold; }
        .card { background: #fff; padding: 30px; margin-bottom: 20px; border-radius: 12px; box-shadow: 0 8px 25px rgba(0,0,0,0.1); }
        .form-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; }
        .form-group { display: flex; flex-direction: column; }
        .form-group label { margin-bottom: 5px; font-weight: bold; color: #555; }
        .form-group input[type="text"], .form-group input[type="number"], .form-group select { padding: 10px; border: 1px solid #ccc; border-radius: 6px; font-size: 1em; }
        .form-group-checkbox { display: flex; align-items: center; gap: 10px; }
        .form-actions { text-align: center; margin-top: 20px; }
        button[type="submit"] { background-color: #007bff; color: white; padding: 12px 25px; border: none; border-radius: 6px; font-size: 1.1em; font-weight: bold; cursor: pointer; transition: background-color 0.3s; }
        .message { padding: 15px; margin-bottom: 20px; border-radius: 6px; text-align: center; font-weight: bold; }
        .success { background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .error { background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
        table { width: 100%; border-collapse: collapse; }
        table th, table td { padding: 12px 15px; text-align: left; border-bottom: 1px solid #ddd; }
        table thead th { background-color: #e9ecef; font-size: 1.1em; }
        table tbody tr:hover { background-color: #f8f9fa; }
        .action-link { text-decoration: none; font-weight: bold; padding: 5px 8px; border-radius: 4px; }
        .action-link.edit { color: #007bff; }
        .action-link.delete { color: #dc3545; }
        .back-link { display: inline-block; margin-bottom: 20px; color: #007bff; text-decoration: none; font-weight: bold; }
        .category-header { background-color: #1a2c4e; color: white; padding: 10px 15px; border-radius: 8px; margin-top: 40px; }
    </style>
</head>
<body>
    <div class="container">
        <a href="pagina.jsp" class="back-link">&larr; Volver al Menú Principal</a>
        <h1>Gestión de Productos</h1>

        <div class="card">
            <h2><%= (productoAEditar != null) ? "Editando Producto" : "Registrar Nuevo Producto" %></h2>
            <form action="gestionProductos.jsp" method="POST">
                <input type="hidden" name="accion" value="<%= (productoAEditar != null) ? "actualizar" : "agregar" %>">
                <% if (productoAEditar != null) { %>
                    <input type="hidden" name="id_producto" value="<%= productoAEditar.getId_producto() %>">
                <% } %>
                <div class="form-grid">
                    <div class="form-group"><label for="nombre_producto">Nombre:</label><input type="text" id="nombre_producto" name="nombre_producto" required value="<%= (productoAEditar != null) ? productoAEditar.getNombre_producto() : "" %>"></div>
                    <div class="form-group"><label for="precio_venta">Precio:</label><input type="number" id="precio_venta" name="precio_venta" step="0.01" required value="<%= (productoAEditar != null) ? productoAEditar.getPrecio_venta() : "" %>"></div>
                    <div class="form-group"><label for="id_categoria">Categoría:</label><select id="id_categoria" name="id_categoria" required><option value="">-- Seleccione --</option><% for (CategoriaProductoDTO cat : listaCategorias) { %><option value="<%= cat.getId_categoria() %>" <%= (productoAEditar != null && productoAEditar.getId_categoria() == cat.getId_categoria()) ? "selected" : "" %>><%= cat.getNombre_categoria() %></option><% } %></select></div>
                    <div class="form-group"><label for="stock">Stock:</label><input type="number" id="stock" name="stock" required value="<%= (productoAEditar != null) ? productoAEditar.getStock() : "" %>"></div>
                    <div class="form-group-checkbox"><label for="disponibilidad">Disponible:</label><input type="checkbox" id="disponibilidad" name="disponibilidad" value="true" <%= (productoAEditar != null && productoAEditar.isDisponibilidad()) || productoAEditar == null ? "checked" : "" %>></div>
                </div>
                <div class="form-actions"><button type="submit"><%= (productoAEditar != null) ? "Actualizar Producto" : "Agregar Producto" %></button></div>
            </form>
        </div>

        <% if (!mensaje.isEmpty()) { out.println(mensaje); } %>

        <div class="header-with-button">
            <h2>Menú de Productos</h2>
            <a href="carta.jsp" target="_blank" class="btn-carta">📋 Obtener Carta</a>
        </div>
        
        <% for (CategoriaProductoDTO categoria : listaCategorias) { %>
            <h3 class="category-header"><%= categoria.getNombre_categoria() %></h3>
            <div class="card">
                <table>
                    <thead><tr><th>Nombre</th><th>Precio</th><th>Stock</th><th>Disponible</th><th>Acciones</th></tr></thead>
                    <tbody>
                        <% for (ProductoDTO prod : listaProductos) { %>
                            <% if (prod.getId_categoria() == categoria.getId_categoria()) { %>
                                <tr>
                                    <td><%= prod.getNombre_producto() %></td>
                                    <td>S/ <%= String.format("%.2f", prod.getPrecio_venta()) %></td>
                                    <td><%= prod.getStock() %></td>
                                    <td><%= prod.isDisponibilidad() ? "Sí" : "No" %></td>
                                    <td>
                                        <a href="gestionProductos.jsp?accion=editar&id=<%= prod.getId_producto() %>" class="action-link edit">Editar</a>
                                        <a href="gestionProductos.jsp?accion=eliminar&id=<%= prod.getId_producto() %>" class="action-link delete" onclick="return confirm('¿Estás seguro?');">Eliminar</a>
                                    </td>
                                </tr>
                            <% } %>
                        <% } %>
                    </tbody>
                </table>
            </div>
        <% } %>
    </div>
</body>
</html>
