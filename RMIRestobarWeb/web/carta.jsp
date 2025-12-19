<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="java.util.*, java.text.SimpleDateFormat" %>
        <%@ page import="Control.ProductoControl" %>
            <%@ page import="DTO.*" %>
                <% // Obtener los productos y definir el orden de las categorías ProductoControl productoControl=new
                    ProductoControl(); List<ProductoDTO> listaProductos = productoControl.listarProductosActivos();

                    List<String> ordenCategorias = Arrays.asList("Snacks", "Platos Principales", "Bebidas");
                        %>
                        <!DOCTYPE html>
                        <html lang="es">

                        <head>
                            <meta charset="UTF-8">
                            <title>Carta del Restaurante</title>
                            <link rel="preconnect" href="https://fonts.googleapis.com">
                            <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
                            <link
                                href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Roboto:wght@400;500&display=swap"
                                rel="stylesheet">
                            <style>
                                body {
                                    font-family: 'Roboto', sans-serif;
                                    background-color: #f0f2f5;
                                    display: flex;
                                    flex-direction: column;
                                    align-items: center;
                                    padding: 20px;
                                }

                                .carta {
                                    background: #fff;
                                    width: 800px;
                                    padding: 40px;
                                    box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
                                    border: 10px solid #c9a97e;
                                }

                                .header {
                                    text-align: center;
                                    border-bottom: 2px solid #c9a97e;
                                    padding-bottom: 20px;
                                    margin-bottom: 30px;
                                }

                                .header h1 {
                                    font-family: 'Playfair Display', serif;
                                    font-size: 3em;
                                    margin: 0;
                                    color: #333;
                                }

                                .category-title {
                                    font-family: 'Playfair Display', serif;
                                    font-size: 2.2em;
                                    color: #c9a97e;
                                    border-bottom: 1px solid #eee;
                                    padding-bottom: 10px;
                                    margin-top: 30px;
                                    margin-bottom: 20px;
                                }

                                .menu-item {
                                    display: flex;
                                    justify-content: space-between;
                                    margin-bottom: 15px;
                                }

                                .item-name {
                                    font-weight: 500;
                                    font-size: 1.1em;
                                }

                                .item-price {
                                    font-weight: 500;
                                    font-size: 1.1em;
                                }

                                .actions {
                                    text-align: center;
                                    margin-top: 20px;
                                    font-family: 'Poppins', sans-serif;
                                }

                                .btn {
                                    padding: 10px 20px;
                                    margin: 0 10px;
                                    background-color: #007bff;
                                    color: white;
                                    text-decoration: none;
                                    border: none;
                                    border-radius: 5px;
                                    cursor: pointer;
                                    font-weight: bold;
                                }

                                .btn-print {
                                    background-color: #28a745;
                                }

                                @media print {
                                    body {
                                        background-color: #fff;
                                        padding: 0;
                                    }

                                    .actions {
                                        display: none;
                                    }

                                    .carta {
                                        box-shadow: none;
                                        width: 100%;
                                        border: none;
                                    }
                                }
                            </style>
                        </head>

                        <body>
                            <div class="carta">
                                <div class="header">
                                    <h1>Restobar 69 - Nuestra Carta</h1>
                                </div>

                                <%-- Mostrar categorías de productos --%>
                                    <% for (String nombreCategoria : ordenCategorias) { %>
                                        <h2 class="category-title">
                                            <%= nombreCategoria %>
                                        </h2>

                                        <%-- Mostrar los productos de la categoría actual --%>
                                            <% for (ProductoDTO producto : listaProductos) { %>
                                                <% if (producto.getNombre_categoria() !=null &&
                                                    producto.getNombre_categoria().equals(nombreCategoria)) { %>
                                                    <div class="menu-item">
                                                        <span class="item-name">
                                                            <%= producto.getNombre_producto() %>
                                                        </span>
                                                        <span class="item-price">S/ <%= String.format("%.2f",
                                                                producto.getPrecio_venta()) %></span>
                                                    </div>
                                                    <% } %>
                                                        <% } %>
                                                            <% } %>
                            </div>

                            <%-- Sección de acciones para volver o imprimir la carta --%>
                                <div class="actions">
                                    <a href="gestionProductos.jsp" class="btn">Volver</a>
                                    <button onclick="window.print()" class="btn btn-print">Imprimir Carta</button>
                                </div>
                        </body>

                        </html>