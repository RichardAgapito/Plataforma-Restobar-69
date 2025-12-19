<%@page import="DTO.UsuarioDTO" %>
    <%@page import="Control.*" %>
        <%@page contentType="text/html" pageEncoding="UTF-8" %>
            <% if ("POST".equalsIgnoreCase(request.getMethod())) { String usuario=request.getParameter("usuario");
                String clave=request.getParameter("clave"); Control.UsuarioControl usuarioControl=new
                Control.UsuarioControl(); UsuarioDTO usuarioValidado=usuarioControl.validarUsuario(usuario, clave); if
                (usuarioValidado !=null) { HttpSession sesion=request.getSession();
                sesion.setAttribute("usuarioLogueado", usuarioValidado); response.sendRedirect("pagina.jsp"); return; }
                else { request.setAttribute("error", "Usuario o contraseña incorrectos, o la cuenta está inactiva." ); }
                } %>
                <!DOCTYPE html>
                <html lang="es">

                <head>
                    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>Login - Sistema Restobar</title>
                    <link rel="preconnect" href="https://fonts.googleapis.com">
                    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
                    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap"
                        rel="stylesheet">
                    <style>
                        body {
                            font-family: 'Poppins', sans-serif;
                            margin: 0;
                            height: 100vh;
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            background-image: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)), url('https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?q=80&w=2070&auto=format&fit=crop');
                            background-size: cover;
                            background-position: center;
                        }

                        .login-card {
                            background: rgba(17, 24, 39, 0.85);
                            padding: 40px;
                            border-radius: 15px;
                            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
                            width: 100%;
                            max-width: 420px;
                            border: 1px solid rgba(255, 255, 255, 0.2);
                            backdrop-filter: blur(10px);
                            color: white;
                        }

                        .login-card h2 {
                            text-align: center;
                            font-weight: 600;
                            font-size: 2em;
                            margin-bottom: 10px;
                        }

                        .login-card p {
                            text-align: center;
                            color: #ddd;
                            margin-bottom: 30px;
                        }

                        .form-group {
                            margin-bottom: 20px;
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

                        .form-group input::placeholder {
                            color: #999;
                        }

                        .form-group input:focus {
                            outline: none;
                            border-color: #4A90E2;
                            box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.3);
                        }

                        .btn-submit {
                            width: 100%;
                            padding: 15px;
                            border: none;
                            border-radius: 8px;
                            background-color: #4A90E2;
                            color: white;
                            font-size: 1.1em;
                            font-weight: 600;
                            cursor: pointer;
                            transition: background-color 0.3s ease;
                        }

                        .btn-submit:hover {
                            background-color: #357ABD;
                        }

                        .error-message {
                            background-color: rgba(220, 53, 69, 0.3);
                            color: #f8d7da;
                            border: 1px solid rgba(220, 53, 69, 0.5);
                            padding: 15px;
                            border-radius: 8px;
                            text-align: center;
                            margin-bottom: 20px;
                        }
                    </style>
                </head>

                <body>
                    <div class="login-card">
                        <h2>Sistema Restobar 69</h2>
                        <p>Por favor, inicia sesión para continuar</p>
                        <form action="index.jsp" method="POST">
                            <% if (request.getAttribute("error") !=null) { %>
                                <div class="error-message">
                                    <%= request.getAttribute("error") %>
                                </div>
                                <% } %>
                                    <div class="form-group">
                                        <label for="usuario">Usuario</label>
                                        <input type="text" id="usuario" name="usuario" placeholder="Ingresa tu usuario"
                                            required>
                                    </div>
                                    <div class="form-group">
                                        <label for="clave">Contraseña</label>
                                        <input type="password" id="clave" name="clave"
                                            placeholder="Ingresa tu contraseña" required>
                                    </div>
                                    <button type="submit" class="btn-submit">Ingresar</button>
                        </form>
                    </div>
                </body>

                </html>