<%@page import="Control.*" %>
    <%@page import="DTO.UsuarioDTO" %>
        <%@page contentType="text/html" pageEncoding="UTF-8" %>
            <% String successMessage=null; String errorMessage=null; // Proceso de registrar usuario if
                ("POST".equalsIgnoreCase(request.getMethod())) { String nombre=request.getParameter("nombre"); String
                apellido=request.getParameter("apellido"); String dni=request.getParameter("dni"); String
                nombreUsuario=request.getParameter("nombre_usuario"); String
                contrasena=request.getParameter("contrasena"); String
                confirmarContrasena=request.getParameter("confirmar_contrasena"); if
                (!contrasena.equals(confirmarContrasena)) { errorMessage="Las contraseñas no coinciden." ; } else {
                UsuarioDTO nuevoUsuario=new UsuarioDTO(); nuevoUsuario.setNombre(nombre);
                nuevoUsuario.setApellido(apellido); nuevoUsuario.setDni(dni);
                nuevoUsuario.setNombreUsuario(nombreUsuario); nuevoUsuario.setContrasena(contrasena);
                nuevoUsuario.setEstado("A"); Control.UsuarioControl usuarioControl=new Control.UsuarioControl(); //
                Comprobaciones try { if (usuarioControl.registrarUsuario(nuevoUsuario)) {
                successMessage="¡Usuario registrado con éxito! Ahora puedes iniciar sesión." ; } else {
                errorMessage="El nombre de usuario ya existe. Por favor, elige otro." ; } } catch (Exception e) {
                errorMessage="Ocurrió un error en el servidor. Inténtalo de nuevo." ; e.printStackTrace(); } } } %>
                <!DOCTYPE html>
                <html lang="es">

                <head>
                    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>Registro - Sistema Restobar</title>
                    <link rel="preconnect" href="https://fonts.googleapis.com">
                    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
                    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap"
                        rel="stylesheet">
                    <style>
                        body {
                            font-family: 'Poppins', sans-serif;
                            margin: 0;
                            padding: 20px 0;
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            background-image: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)), url('https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?q=80&w=2070&auto=format&fit=crop');
                            background-size: cover;
                            background-position: center;
                        }

                        .register-card {
                            background: rgba(17, 24, 39, 0.9);
                            padding: 40px;
                            border-radius: 15px;
                            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
                            width: 100%;
                            max-width: 500px;
                            border: 1px solid rgba(255, 255, 255, 0.2);
                            backdrop-filter: blur(10px);
                            color: white;
                        }

                        .register-card h2 {
                            text-align: center;
                            font-weight: 600;
                            font-size: 2em;
                            margin-bottom: 30px;
                        }

                        .form-group {
                            margin-bottom: 15px;
                        }

                        .form-group label {
                            display: block;
                            margin-bottom: 8px;
                            font-weight: 500;
                            color: #ccc;
                        }

                        .form-group input {
                            width: 100%;
                            padding: 12px;
                            border-radius: 8px;
                            border: 1px solid rgba(255, 255, 255, 0.3);
                            background-color: rgba(255, 255, 255, 0.1);
                            color: white;
                            font-size: 1em;
                            box-sizing: border-box;
                        }

                        .btn-submit {
                            width: 100%;
                            padding: 15px;
                            border: none;
                            border-radius: 8px;
                            background-color: #28a745;
                            color: white;
                            font-size: 1.1em;
                            font-weight: 600;
                            cursor: pointer;
                            transition: background-color 0.3s ease;
                            margin-top: 10px;
                        }

                        .btn-submit:hover {
                            background-color: #218838;
                        }

                        .message {
                            padding: 15px;
                            border-radius: 8px;
                            text-align: center;
                            margin-bottom: 20px;
                            font-weight: 500;
                        }

                        .success-message {
                            background-color: rgba(40, 167, 69, 0.3);
                            color: #d4edda;
                            border: 1px solid rgba(40, 167, 69, 0.5);
                        }

                        .error-message {
                            background-color: rgba(220, 53, 69, 0.3);
                            color: #f8d7da;
                            border: 1px solid rgba(220, 53, 69, 0.5);
                        }

                        .login-link {
                            text-align: center;
                            margin-top: 20px;
                        }

                        .login-link a {
                            color: #4A90E2;
                            text-decoration: none;
                            font-weight: 600;
                        }
                    </style>
                </head>

                <body>
                    <div class="register-card">
                        <h2>Crear una nueva cuenta</h2>
                        <% if (successMessage !=null) { %>
                            <div class="message success-message">
                                <%= successMessage %>
                            </div>
                            <div class="login-link"><a href="index.jsp">Ir a Iniciar Sesión</a></div>
                            <% } else { %>
                                <form action="registrar.jsp" method="POST">
                                    <% if (errorMessage !=null) { %>
                                        <div class="message error-message">
                                            <%= errorMessage %>
                                        </div>
                                        <% } %>
                                            <div class="form-group">
                                                <label for="nombre">Nombre</label>
                                                <input type="text" id="nombre" name="nombre" required>
                                            </div>
                                            <div class="form-group">
                                                <label for="apellido">Apellido</label>
                                                <input type="text" id="apellido" name="apellido" required>
                                            </div>
                                            <div class="form-group">
                                                <label for="dni">DNI</label>
                                                <input type="text" id="dni" name="dni" required>
                                            </div>
                                            <div class="form-group">
                                                <label for="nombre_usuario">Nombre de Usuario</label>
                                                <input type="text" id="nombre_usuario" name="nombre_usuario" required>
                                            </div>
                                            <div class="form-group">
                                                <label for="contrasena">Contraseña</label>
                                                <input type="password" id="contrasena" name="contrasena" required>
                                            </div>
                                            <div class="form-group">
                                                <label for="confirmar_contrasena">Confirmar Contraseña</label>
                                                <input type="password" id="confirmar_contrasena"
                                                    name="confirmar_contrasena" required>
                                            </div>
                                            <button type="submit" class="btn-submit">Registrarme</button>
                                </form>
                                <div class="login-link">
                                    ¿Ya tienes una cuenta? <a href="index.jsp">Inicia Sesión</a>
                                </div>
                                <% } %>
                    </div>
                </body>

                </html>