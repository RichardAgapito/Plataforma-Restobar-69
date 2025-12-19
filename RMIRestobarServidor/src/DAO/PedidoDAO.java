package DAO;

import DTO.DetallePedidoDTO;
import DTO.PedidoDTO;
import Interface.IPedido;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PedidoDAO extends UnicastRemoteObject implements IPedido {

    public PedidoDAO() throws RemoteException {
        super();
    }

    @Override
    public boolean pagarPedidoYLiberarMesa(int idPedido, int idMesa, int idMetodoPago, double monto)
            throws RemoteException {
        String sqlInsertPago = "INSERT INTO Pago (id_pedido, id_metodo_pago, monto) VALUES (?, ?, ?)";
        String sqlUpdatePedido = "UPDATE Pedidos SET id_estado_pedido = 3, total = ? WHERE id_pedido = ?";
        String sqlUpdateMesa = "UPDATE Mesas SET estado = 'L' WHERE id_mesa = ?";
        Connection cnx = null;
        try {
            cnx = conexion.obtenerConexion();
            if (cnx == null)
                return false;
            cnx.setAutoCommit(false);

            try (PreparedStatement pstPago = cnx.prepareStatement(sqlInsertPago)) {
                pstPago.setInt(1, idPedido);
                pstPago.setInt(2, idMetodoPago);
                pstPago.setDouble(3, monto);
                pstPago.executeUpdate();
            }

            try (PreparedStatement pstPedido = cnx.prepareStatement(sqlUpdatePedido)) {
                pstPedido.setDouble(1, monto);
                pstPedido.setInt(2, idPedido);
                pstPedido.executeUpdate();
            }

            try (PreparedStatement pstMesa = cnx.prepareStatement(sqlUpdateMesa)) {
                pstMesa.setInt(1, idMesa);
                pstMesa.executeUpdate();
            }

            cnx.commit();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            try {
                if (cnx != null)
                    cnx.rollback();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            return false;
        } finally {
            try {
                if (cnx != null) {
                    cnx.setAutoCommit(true);
                    cnx.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    @Override
    public PedidoDTO obtenerOCrearPedidoActivo(int idMesa) throws RemoteException {
        String sqlSelect = "SELECT id_pedido, id_mesa, id_estado_pedido, total, dni_cliente FROM Pedidos WHERE id_mesa = ? AND (id_estado_pedido = 1 OR id_estado_pedido = 2)";
        String sqlInsert = "INSERT INTO Pedidos (id_mesa, id_estado_pedido) VALUES (?, 1);";

        try (Connection cnx = conexion.obtenerConexion()) {
            try (PreparedStatement pstSelect = cnx.prepareStatement(sqlSelect)) {
                pstSelect.setInt(1, idMesa);
                ResultSet rs = pstSelect.executeQuery();
                if (rs.next()) {
                    PedidoDTO pedido = new PedidoDTO();
                    pedido.setId_pedido(rs.getInt("id_pedido"));
                    pedido.setId_mesa(rs.getInt("id_mesa"));
                    pedido.setId_estado_pedido(rs.getInt("id_estado_pedido"));
                    pedido.setTotal(rs.getDouble("total"));
                    pedido.setDni_cliente(rs.getString("dni_cliente"));
                    return pedido;
                }
            }

            try (PreparedStatement pstInsert = cnx.prepareStatement(sqlInsert, Statement.RETURN_GENERATED_KEYS)) {
                pstInsert.setInt(1, idMesa);
                pstInsert.executeUpdate();
                ResultSet generatedKeys = pstInsert.getGeneratedKeys();
                if (generatedKeys.next()) {
                    int idNuevoPedido = generatedKeys.getInt(1);
                    return obtenerPedidoPorId(idNuevoPedido);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public boolean confirmarPedidoYocuparMesa(int idPedido, int idMesa, String dni) throws RemoteException {
        String sqlUpdatePedido = "UPDATE Pedidos SET id_estado_pedido = 2, dni_cliente = ? WHERE id_pedido = ?";
        String sqlUpdateMesa = "UPDATE Mesas SET estado = 'O' WHERE id_mesa = ?";
        Connection cnx = null;
        try {
            cnx = conexion.obtenerConexion();
            if (cnx == null)
                return false;
            cnx.setAutoCommit(false);

            try (PreparedStatement pstPedido = cnx.prepareStatement(sqlUpdatePedido)) {
                pstPedido.setString(1, dni);
                pstPedido.setInt(2, idPedido);
                pstPedido.executeUpdate();
            }

            try (PreparedStatement pstMesa = cnx.prepareStatement(sqlUpdateMesa)) {
                pstMesa.setInt(1, idMesa);
                pstMesa.executeUpdate();
            }

            cnx.commit();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            try {
                if (cnx != null)
                    cnx.rollback();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            return false;
        } finally {
            try {
                if (cnx != null) {
                    cnx.setAutoCommit(true);
                    cnx.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    @Override
    public PedidoDTO obtenerPedidoPorId(int idPedido) throws RemoteException {
        String sql = "SELECT id_pedido, id_mesa, id_estado_pedido, total, dni_cliente FROM Pedidos WHERE id_pedido = ?";
        try (Connection cnx = conexion.obtenerConexion();
                PreparedStatement pst = cnx.prepareStatement(sql)) {
            pst.setInt(1, idPedido);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                PedidoDTO pedido = new PedidoDTO();
                pedido.setId_pedido(rs.getInt("id_pedido"));
                pedido.setId_mesa(rs.getInt("id_mesa"));
                pedido.setId_estado_pedido(rs.getInt("id_estado_pedido"));
                pedido.setTotal(rs.getDouble("total"));
                pedido.setDni_cliente(rs.getString("dni_cliente"));
                return pedido;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public List<DetallePedidoDTO> obtenerDetallesDePedido(int idPedido) throws RemoteException {
        List<DetallePedidoDTO> detalles = new ArrayList<>();
        String sql = "SELECT d.id_detalle, d.id_pedido, p.nombre_producto, d.cantidad, d.precio_unitario, d.subtotal " +
                "FROM Detalle_Pedido d JOIN Productos p ON d.id_producto = p.id_producto " +
                "WHERE d.id_pedido = ?";
        try (Connection cnx = conexion.obtenerConexion();
                PreparedStatement pst = cnx.prepareStatement(sql)) {
            pst.setInt(1, idPedido);
            ResultSet rs = pst.executeQuery();
            while (rs.next()) {
                DetallePedidoDTO detalle = new DetallePedidoDTO();
                detalle.setId_detalle(rs.getInt("id_detalle"));
                detalle.setId_pedido(rs.getInt("id_pedido"));
                detalle.setNombre_producto(rs.getString("nombre_producto"));
                detalle.setCantidad(rs.getInt("cantidad"));
                detalle.setPrecio_unitario(rs.getDouble("precio_unitario"));
                detalle.setSubtotal(rs.getDouble("subtotal"));
                detalles.add(detalle);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return detalles;
    }

    @Override
    public boolean agregarProductoAPedido(int idPedido, int idProducto, int cantidad, double precioUnitario)
            throws RemoteException {
        String sql = "INSERT INTO Detalle_Pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES (?, ?, ?, ?)";
        try (Connection cnx = conexion.obtenerConexion();
                PreparedStatement pst = cnx.prepareStatement(sql)) {
            pst.setInt(1, idPedido);
            pst.setInt(2, idProducto);
            pst.setInt(3, cantidad);
            pst.setDouble(4, precioUnitario);
            return pst.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean eliminarProductoDePedido(int idDetalle) throws RemoteException {
        String sql = "DELETE FROM Detalle_Pedido WHERE id_detalle = ?";
        try (Connection cnx = conexion.obtenerConexion();
                PreparedStatement pst = cnx.prepareStatement(sql)) {
            pst.setInt(1, idDetalle);
            return pst.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean actualizarCantidadProducto(int idDetalle, int nuevaCantidad) throws RemoteException {
        if (nuevaCantidad <= 0) {
            return eliminarProductoDePedido(idDetalle);
        }
        String sql = "UPDATE Detalle_Pedido SET cantidad = ? WHERE id_detalle = ?";
        try (Connection cnx = conexion.obtenerConexion();
                PreparedStatement pst = cnx.prepareStatement(sql)) {
            pst.setInt(1, nuevaCantidad);
            pst.setInt(2, idDetalle);
            return pst.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean cancelarPedidoConfirmado(int idPedido, int idMesa) throws RemoteException {
        String sqlUpdatePedido = "UPDATE Pedidos SET id_estado_pedido = 4 WHERE id_pedido = ?";
        String sqlUpdateMesa = "UPDATE Mesas SET estado = 'L' WHERE id_mesa = ?";
        Connection cnx = null;
        try {
            cnx = conexion.obtenerConexion();
            if (cnx == null)
                return false;
            cnx.setAutoCommit(false);
            try (PreparedStatement pstPedido = cnx.prepareStatement(sqlUpdatePedido)) {
                pstPedido.setInt(1, idPedido);
                pstPedido.executeUpdate();
            }
            try (PreparedStatement pstMesa = cnx.prepareStatement(sqlUpdateMesa)) {
                pstMesa.setInt(1, idMesa);
                pstMesa.executeUpdate();
            }
            cnx.commit();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            try {
                if (cnx != null)
                    cnx.rollback();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            return false;
        } finally {
            try {
                if (cnx != null) {
                    cnx.setAutoCommit(true);
                    cnx.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
