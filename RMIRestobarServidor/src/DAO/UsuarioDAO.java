package DAO;

import DTO.UsuarioDTO;
import Interface.IUsuario;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UsuarioDAO extends UnicastRemoteObject implements IUsuario {

    private Connection conn;

    public UsuarioDAO() throws RemoteException {
        super();
    }

    @Override
    public UsuarioDTO validarUsuario(String username, String password) throws RemoteException {
        UsuarioDTO usuario = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        String sql = "SELECT id_usuario, nombre, apellido, dni, nombre_usuario, estado FROM dbo.Usuarios WHERE nombre_usuario = ? AND contrasena = ? AND estado = 'A'";

        try {
            conn = conexion.obtenerConexion();
            ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);
            rs = ps.executeQuery();

            if (rs.next()) {
                usuario = new UsuarioDTO();
                usuario.setIdUsuario(rs.getInt("id_usuario"));
                usuario.setNombre(rs.getString("nombre"));
                usuario.setApellido(rs.getString("apellido"));
                usuario.setDni(rs.getString("dni"));
                usuario.setNombreUsuario(rs.getString("nombre_usuario"));
                usuario.setEstado(rs.getString("estado"));
            }
        } catch (SQLException e) {
            System.err.println("Error al validar usuario: " + e.getMessage());
            e.printStackTrace();
        } finally {
            try {
                if (rs != null)
                    rs.close();
                if (ps != null)
                    ps.close();
                if (conn != null)
                    conn.close();
            } catch (SQLException e) {
                System.err.println("Error al cerrar recursos: " + e.getMessage());
            }
        }
        return usuario;
    }

    @Override
    public boolean existeUsuario(String nombreUsuario) throws RemoteException {
        PreparedStatement ps = null;
        ResultSet rs = null;
        String sql = "SELECT COUNT(*) FROM dbo.Usuarios WHERE nombre_usuario = ?";
        boolean existe = false;
        try {
            conn = conexion.obtenerConexion();
            ps = conn.prepareStatement(sql);
            ps.setString(1, nombreUsuario);
            rs = ps.executeQuery();
            if (rs.next()) {
                if (rs.getInt(1) > 0) {
                    existe = true;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null)
                    rs.close();
                if (ps != null)
                    ps.close();
                if (conn != null)
                    conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return existe;
    }

    @Override
    public boolean registrarUsuario(UsuarioDTO usuario) throws RemoteException {
        if (existeUsuario(usuario.getNombreUsuario())) {
            return false;
        }

        PreparedStatement ps = null;
        String sql = "INSERT INTO dbo.Usuarios (nombre, apellido, dni, nombre_usuario, contrasena, estado) VALUES (?, ?, ?, ?, ?, ?)";
        boolean registrado = false;
        try {
            conn = conexion.obtenerConexion();
            ps = conn.prepareStatement(sql);
            ps.setString(1, usuario.getNombre());
            ps.setString(2, usuario.getApellido());
            ps.setString(3, usuario.getDni());
            ps.setString(4, usuario.getNombreUsuario());
            ps.setString(5, usuario.getContrasena());
            ps.setString(6, usuario.getEstado());

            if (ps.executeUpdate() > 0) {
                registrado = true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (ps != null)
                    ps.close();
                if (conn != null)
                    conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return registrado;
    }

    @Override
    public List<UsuarioDTO> listarTodosLosUsuarios() throws RemoteException {
        List<UsuarioDTO> listaUsuarios = new ArrayList<>();
        String sql = "SELECT id_usuario, nombre, apellido, dni, nombre_usuario, estado FROM dbo.Usuarios ORDER BY id_usuario";

        try (Connection cnx = conexion.obtenerConexion();
                Statement st = cnx.createStatement();
                ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                UsuarioDTO usuario = new UsuarioDTO();
                usuario.setIdUsuario(rs.getInt("id_usuario"));
                usuario.setNombre(rs.getString("nombre"));
                usuario.setApellido(rs.getString("apellido"));
                usuario.setDni(rs.getString("dni"));
                usuario.setNombreUsuario(rs.getString("nombre_usuario"));
                usuario.setEstado(rs.getString("estado"));
                listaUsuarios.add(usuario);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return listaUsuarios;
    }

    @Override
    public boolean actualizarUsuario(UsuarioDTO usuario) throws RemoteException {
        String sql = "UPDATE dbo.Usuarios SET nombre = ?, apellido = ?, dni = ? WHERE id_usuario = ?";
        try (Connection cnx = conexion.obtenerConexion();
                PreparedStatement ps = cnx.prepareStatement(sql)) {
            ps.setString(1, usuario.getNombre());
            ps.setString(2, usuario.getApellido());
            ps.setString(3, usuario.getDni());
            ps.setInt(4, usuario.getIdUsuario());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean cambiarEstadoUsuario(int idUsuario, String nuevoEstado) throws RemoteException {
        String sql = "UPDATE dbo.Usuarios SET estado = ? WHERE id_usuario = ?";
        try (Connection cnx = conexion.obtenerConexion();
                PreparedStatement ps = cnx.prepareStatement(sql)) {
            ps.setString(1, nuevoEstado);
            ps.setInt(2, idUsuario);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
