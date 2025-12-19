<%@page import="java.util.List" %>
    <%@page import="DTO.UsuarioDTO" %>
        <%@page import="Control.UsuarioControl" %>
            <%@page contentType="text/html" pageEncoding="UTF-8" %>
                <% HttpSession sesion=request.getSession(false); UsuarioDTO usuarioLogueado=(sesion !=null) ?
                    (UsuarioDTO) sesion.getAttribute("usuarioLogueado") : null; if (usuarioLogueado==null) {
                    response.sendRedirect("index.jsp"); return; } UsuarioControl usuarioControl=new UsuarioControl(); if
                    ("POST".equalsIgnoreCase(request.getMethod())) { String accion=request.getParameter("accion"); try {
                    if ("registrar".equals(accion)) { String nombre=request.getParameter("nombre"); String
                    apellido=request.getParameter("apellido"); String dni=request.getParameter("dni"); String
                    nombreUsuario=request.getParameter("nombreUsuario"); String
                    contrasena=request.getParameter("contrasena"); UsuarioDTO nuevoUsuario=new UsuarioDTO();
                    nuevoUsuario.setNombre(nombre); nuevoUsuario.setApellido(apellido); nuevoUsuario.setDni(dni);
                    nuevoUsuario.setNombreUsuario(nombreUsuario); nuevoUsuario.setContrasena(contrasena);
                    nuevoUsuario.setEstado("A"); boolean registrado=usuarioControl.registrarUsuario(nuevoUsuario); if
                    (registrado) { request.setAttribute("mensajeExito", "¡Usuario registrado correctamente!" ); } else {
                    request.setAttribute("mensajeError", "El nombre de usuario '" + nombreUsuario
                    + "' ya existe. Por favor, elige otro." ); } } else if ("actualizar".equals(accion)) { int
                    idUsuario=Integer.parseInt(request.getParameter("idUsuario")); String
                    nombre=request.getParameter("nombreEditar"); String apellido=request.getParameter("apellidoEditar");
                    String dni=request.getParameter("dniEditar"); UsuarioDTO usuarioActualizado=new UsuarioDTO();
                    usuarioActualizado.setIdUsuario(idUsuario); usuarioActualizado.setNombre(nombre);
                    usuarioActualizado.setApellido(apellido); usuarioActualizado.setDni(dni); boolean
                    actualizado=usuarioControl.actualizarUsuario(usuarioActualizado); if (actualizado) {
                    request.setAttribute("mensajeExito", "¡Usuario actualizado correctamente!" ); } else {
                    request.setAttribute("mensajeError", "No se pudo actualizar el usuario." ); } } else if
                    ("cambiarEstado".equals(accion)) { int
                    idUsuario=Integer.parseInt(request.getParameter("idUsuario")); String
                    estadoActual=request.getParameter("estadoActual"); String nuevoEstado="A" .equals(estadoActual)
                    ? "I" : "A" ; boolean cambiado=usuarioControl.cambiarEstadoUsuario(idUsuario, nuevoEstado); if
                    (cambiado) { request.setAttribute("mensajeExito", "¡Estado del usuario cambiado correctamente!" ); }
                    else { request.setAttribute("mensajeError", "No se pudo cambiar el estado del usuario." ); } } }
                    catch (Exception e) { request.setAttribute("mensajeError", "Ocurrió un error: " + e.getMessage());
                    e.printStackTrace(); } } List<UsuarioDTO> listaUsuarios = usuarioControl.listarTodosLosUsuarios();
                    %>
                    <!DOCTYPE html>
                    <html lang="es">

                    <head>
                        <meta charset="UTF-8">
                        <title>Gestión de Usuarios</title>
                        <meta name="viewport" content="width=device-width, initial-scale=1.0">
                        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap"
                            rel="stylesheet">
                        <style>
                            body {
                                font-family: 'Poppins', sans-serif;
                                background-color: #f0f2f5;
                                margin: 0;
                                padding: 20px;
                            }

                            .container {
                                max-width: 1200px;
                                margin: auto;
                                background: white;
                                padding: 30px;
                                border-radius: 12px;
                                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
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

                            .form-container {
                                display: grid;
                                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                                gap: 20px;
                                margin-bottom: 20px;
                            }

                            .form-group {
                                display: flex;
                                flex-direction: column;
                            }

                            .form-group label {
                                margin-bottom: 8px;
                                font-weight: 500;
                                color: #333;
                            }

                            .form-group input {
                                padding: 12px;
                                border-radius: 8px;
                                border: 1px solid #ddd;
                                font-size: 1em;
                            }

                            .form-group input:focus {
                                outline: none;
                                box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.25);
                                border-color: #007bff;
                            }

                            .btn {
                                padding: 8px 15px;
                                border: none;
                                border-radius: 6px;
                                font-weight: bold;
                                cursor: pointer;
                                transition: opacity 0.2s;
                                text-decoration: none;
                                display: inline-block;
                                text-align: center;
                            }

                            .btn-submit {
                                background-color: #28a745;
                                color: white;
                                padding: 12px 20px;
                                border-radius: 8px;
                                grid-column: 1 / -1;
                                width: fit-content;
                                justify-self: center;
                            }

                            .btn-submit:hover {
                                background-color: #218838;
                            }

                            .btn-edit {
                                background-color: #ffc107;
                                color: #212529;
                            }

                            .btn-deactivate {
                                background-color: #dc3545;
                                color: white;
                            }

                            .btn-activate {
                                background-color: #17a2b8;
                                color: white;
                            }

                            .btn:hover {
                                opacity: 0.85;
                            }

                            .table-container {
                                overflow-x: auto;
                                margin-top: 30px;
                            }

                            table {
                                width: 100%;
                                border-collapse: collapse;
                            }

                            th,
                            td {
                                padding: 15px;
                                text-align: left;
                                border-bottom: 1px solid #ddd;
                            }

                            th {
                                background-color: #1a2c4e;
                                color: white;
                            }

                            tr:nth-child(even) {
                                background-color: #f8f9fa;
                            }

                            .status-active {
                                color: #28a745;
                                font-weight: bold;
                            }

                            .status-inactive {
                                color: #dc3545;
                                font-weight: bold;
                            }

                            .message {
                                padding: 15px;
                                border-radius: 8px;
                                text-align: center;
                                margin-bottom: 20px;
                                font-weight: 500;
                            }

                            .message.success {
                                background-color: #d4edda;
                                color: #155724;
                                border: 1px solid #c3e6cb;
                            }

                            .message.error {
                                background-color: #f8d7da;
                                color: #721c24;
                                border: 1px solid #f5c6cb;
                            }

                            #form-errors {
                                background-color: #f8d7da;
                                color: #721c24;
                                border: 1px solid #f5c6cb;
                                padding: 15px;
                                border-radius: 8px;
                                margin-bottom: 20px;
                                display: none;
                            }

                            #form-errors ul {
                                margin: 0;
                                padding-left: 20px;
                            }

                            /* Estilos del Modal */
                            .modal {
                                display: none;
                                position: fixed;
                                z-index: 1000;
                                left: 0;
                                top: 0;
                                width: 100%;
                                height: 100%;
                                overflow: auto;
                                background-color: rgba(0, 0, 0, 0.5);
                            }

                            .modal-content {
                                background-color: #fefefe;
                                margin: 10% auto;
                                padding: 30px;
                                border: 1px solid #888;
                                width: 80%;
                                max-width: 500px;
                                border-radius: 12px;
                                box-shadow: 0 5px 20px rgba(0, 0, 0, 0.3);
                            }

                            .close-button {
                                color: #aaa;
                                float: right;
                                font-size: 28px;
                                font-weight: bold;
                            }

                            .close-button:hover,
                            .close-button:focus {
                                color: black;
                                text-decoration: none;
                                cursor: pointer;
                            }
                        </style>
                    </head>

                    <body>
                        <div class="container">
                            <a href="pagina.jsp" class="back-link">&larr; Volver al Menú Principal</a>
                            <h1>Gestión de Usuarios</h1>

                            <h2>Registrar Nuevo Usuario</h2>

                            <% if (request.getAttribute("mensajeExito") !=null) { %>
                                <div class="message success">
                                    <%= request.getAttribute("mensajeExito") %>
                                </div>
                                <% } %>
                                    <% if (request.getAttribute("mensajeError") !=null) { %>
                                        <div class="message error">
                                            <%= request.getAttribute("mensajeError") %>
                                        </div>
                                        <% } %>

                                            <div id="form-errors"></div>

                                            <form name="registroForm" action="gestionUsuarios.jsp" method="POST"
                                                onsubmit="return validarFormulario()">
                                                <input type="hidden" name="accion" value="registrar">
                                                <div class="form-container">
                                                    <div class="form-group">
                                                        <label for="nombre">Nombres</label>
                                                        <input type="text" id="nombre" name="nombre" required
                                                            pattern="[A-Za-zÀ-ÿ\s]+"
                                                            title="Solo se permiten letras y espacios.">
                                                    </div>
                                                    <div class="form-group">
                                                        <label for="apellido">Apellidos</label>
                                                        <input type="text" id="apellido" name="apellido" required
                                                            pattern="[A-Za-zÀ-ÿ\s]+"
                                                            title="Solo se permiten letras y espacios.">
                                                    </div>
                                                    <div class="form-group">
                                                        <label for="dni">DNI</label>
                                                        <input type="text" id="dni" name="dni" required maxlength="8"
                                                            oninput="this.value = this.value.replace(/[^0-9]/g, '')"
                                                            pattern="\d{8}"
                                                            title="Debe contener exactamente 8 dígitos numéricos.">
                                                    </div>
                                                    <div class="form-group">
                                                        <label for="nombreUsuario">Nombre de Usuario</label>
                                                        <input type="text" id="nombreUsuario" name="nombreUsuario"
                                                            required pattern="[a-zA-Z0-9_]{4,}"
                                                            title="Mínimo 4 caracteres. Solo letras, números y guion bajo.">
                                                    </div>
                                                    <div class="form-group">
                                                        <label for="contrasena">Contraseña</label>
                                                        <input type="password" id="contrasena" name="contrasena"
                                                            required minlength="6"
                                                            title="La contraseña debe tener al menos 6 caracteres.">
                                                    </div>
                                                </div>
                                                <button type="submit" class="btn btn-submit">Registrar Usuario</button>
                                            </form>

                                            <hr style="margin: 40px 0; border: 1px solid #eee;">
                                            <h2>Usuarios Registrados</h2>
                                            <div class="table-container">
                                                <table>
                                                    <thead>
                                                        <tr>
                                                            <th>ID</th>
                                                            <th>Nombre Completo</th>
                                                            <th>DNI</th>
                                                            <th>Usuario</th>
                                                            <th>Estado</th>
                                                            <th>Acciones</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <% for (UsuarioDTO u : listaUsuarios) { %>
                                                            <tr>
                                                                <td>
                                                                    <%= u.getIdUsuario() %>
                                                                </td>
                                                                <td>
                                                                    <%= u.getNombre() + " " + u.getApellido() %>
                                                                </td>
                                                                <td>
                                                                    <%= u.getDni() %>
                                                                </td>
                                                                <td>
                                                                    <%= u.getNombreUsuario() %>
                                                                </td>
                                                                <td>
                                                                    <% if ("A".equals(u.getEstado())) { %>
                                                                        <span class="status-active">Activo</span>
                                                                        <% } else { %>
                                                                            <span
                                                                                class="status-inactive">Inactivo</span>
                                                                            <% } %>
                                                                </td>
                                                                <td>
                                                                    <button class="btn btn-edit"
                                                                        onclick="abrirModalEditar('<%= u.getIdUsuario() %>', '<%= u.getNombre() %>', '<%= u.getApellido() %>', '<%= u.getDni() %>')">Editar</button>

                                                                    <form action="gestionUsuarios.jsp" method="POST"
                                                                        style="display:inline;">
                                                                        <input type="hidden" name="accion"
                                                                            value="cambiarEstado">
                                                                        <input type="hidden" name="idUsuario"
                                                                            value="<%= u.getIdUsuario() %>">
                                                                        <input type="hidden" name="estadoActual"
                                                                            value="<%= u.getEstado() %>">
                                                                        <% if ("A".equals(u.getEstado())) { %>
                                                                            <button type="submit"
                                                                                class="btn btn-deactivate">Desactivar</button>
                                                                            <% } else { %>
                                                                                <button type="submit"
                                                                                    class="btn btn-activate">Activar</button>
                                                                                <% } %>
                                                                    </form>
                                                                </td>
                                                            </tr>
                                                            <% } %>
                                                    </tbody>
                                                </table>
                                            </div>
                        </div>

                        <!-- El Modal para Editar -->
                        <div id="editarUsuarioModal" class="modal">
                            <div class="modal-content">
                                <span class="close-button" onclick="cerrarModalEditar()">&times;</span>
                                <h2>Editar Usuario</h2>
                                <form name="editarForm" action="gestionUsuarios.jsp" method="POST">
                                    <input type="hidden" name="accion" value="actualizar">
                                    <input type="hidden" id="idUsuarioEditar" name="idUsuario">

                                    <div class="form-group">
                                        <label for="nombreEditar">Nombres</label>
                                        <input type="text" id="nombreEditar" name="nombreEditar" required
                                            pattern="[A-Za-zÀ-ÿ\s]+" title="Solo se permiten letras y espacios.">
                                    </div>
                                    <div class="form-group">
                                        <label for="apellidoEditar">Apellidos</label>
                                        <input type="text" id="apellidoEditar" name="apellidoEditar" required
                                            pattern="[A-Za-zÀ-ÿ\s]+" title="Solo se permiten letras y espacios.">
                                    </div>
                                    <div class="form-group">
                                        <label for="dniEditar">DNI</label>
                                        <input type="text" id="dniEditar" name="dniEditar" required maxlength="8"
                                            oninput="this.value = this.value.replace(/[^0-9]/g, '')" pattern="\d{8}"
                                            title="Debe contener exactamente 8 dígitos numéricos.">
                                    </div>
                                    <button type="submit" class="btn btn-submit" style="margin-top: 10px;">Guardar
                                        Cambios</button>
                                </form>
                            </div>
                        </div>

                        <script>
                            function validarFormulario() {

                                const form = document.forms["registroForm"];
                                const nombre = form["nombre"].value.trim();
                                const apellido = form["apellido"].value.trim();
                                const dni = form["dni"].value.trim();
                                const nombreUsuario = form["nombreUsuario"].value.trim();
                                const contrasena = form["contrasena"].value.trim();

                                const errorContainer = document.getElementById("form-errors");
                                let errores = [];

                                const soloLetras = /^[A-Za-zÀ-ÿ\s]+$/;
                                const soloNumeros = /^\d+$/;
                                const usuarioValido = /^[a-zA-Z0-9_]+$/;

                                errorContainer.innerHTML = "";
                                errorContainer.style.display = "none";

                                if (!soloLetras.test(nombre)) {
                                    errores.push("El nombre solo puede contener letras y espacios.");
                                }
                                if (!soloLetras.test(apellido)) {
                                    errores.push("El apellido solo puede contener letras y espacios.");
                                }
                                if (!soloNumeros.test(dni) || dni.length !== 8) {
                                    errores.push("El DNI debe contener exactamente 8 dígitos numéricos.");
                                }
                                if (!usuarioValido.test(nombreUsuario) || nombreUsuario.length < 4) {
                                    errores.push("El nombre de usuario debe tener al menos 4 caracteres y solo puede contener letras, números y guion bajo (_).");
                                }
                                if (contrasena.length < 6) {
                                    errores.push("La contraseña debe tener al menos 6 caracteres.");
                                }

                                if (errores.length > 0) {
                                    let errorList = "<ul>";
                                    for (let i = 0; i < errores.length; i++) {
                                        errorList += "<li>" + errores[i] + "</li>";
                                    }
                                    errorList += "</ul>";

                                    errorContainer.innerHTML = errorList;
                                    errorContainer.style.display = "block";
                                    return false;
                                }
                                return true;
                            }


                            const modal = document.getElementById('editarUsuarioModal');

                            function abrirModalEditar(id, nombre, apellido, dni) {
                                document.getElementById('idUsuarioEditar').value = id;
                                document.getElementById('nombreEditar').value = nombre;
                                document.getElementById('apellidoEditar').value = apellido;
                                document.getElementById('dniEditar').value = dni;
                                modal.style.display = "block";
                            }

                            function cerrarModalEditar() {
                                modal.style.display = "none";
                            }


                            window.onclick = function (event) {
                                if (event.target == modal) {
                                    cerrarModalEditar();
                                }
                            }
                        </script>
                    </body>

                    </html>