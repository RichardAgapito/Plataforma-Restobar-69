package DAO;

import DTO.PagoDTO;
import Interface.IPago;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PagoDAO extends UnicastRemoteObject implements IPago {

    public PagoDAO() throws RemoteException {
        super();
    }

    @Override
    public PagoDTO obtenerPagoPorPedido(int idPedido) throws RemoteException {
        PagoDTO pago = null;
        String sql = "SELECT p.*, mp.nombre_pago FROM Pago p " +
                "JOIN Metodo_Pago mp ON p.id_metodo_pago = mp.id_metodo_pago " +
                "WHERE p.id_pedido = ?";
        try (Connection cnx = conexion.obtenerConexion();
                PreparedStatement pst = cnx.prepareStatement(sql)) {
            pst.setInt(1, idPedido);
            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    pago = new PagoDTO();
                    pago.setId_pago(rs.getInt("id_pago"));
                    pago.setId_pedido(rs.getInt("id_pedido"));
                    pago.setMonto(rs.getBigDecimal("monto"));
                    pago.setFecha_pago(rs.getTimestamp("fecha_pago"));
                    pago.setNombre_metodo_pago(rs.getString("nombre_pago"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return pago;
    }

    @Override
    public List<PagoDTO> listarTodosLosPagos() throws RemoteException {
        List<PagoDTO> listaPagos = new ArrayList<>();
        String sql = "SELECT p.id_pago, p.id_pedido, pe.dni_cliente, p.monto, p.fecha_pago, mp.nombre_pago, m.numero_mesa "
                +
                "FROM Pago p " +
                "JOIN Metodo_Pago mp ON p.id_metodo_pago = mp.id_metodo_pago " +
                "JOIN Pedidos pe ON p.id_pedido = pe.id_pedido " +
                "JOIN Mesas m ON pe.id_mesa = m.id_mesa " +
                "ORDER BY p.fecha_pago DESC";

        try (Connection cnx = conexion.obtenerConexion();
                Statement st = cnx.createStatement();
                ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                PagoDTO pago = new PagoDTO();
                pago.setId_pago(rs.getInt("id_pago"));
                pago.setId_pedido(rs.getInt("id_pedido"));
                pago.setDni_cliente(rs.getString("dni_cliente"));
                pago.setMonto(rs.getBigDecimal("monto"));
                pago.setFecha_pago(rs.getTimestamp("fecha_pago"));
                pago.setNombre_metodo_pago(rs.getString("nombre_pago"));
                pago.setNumero_mesa(rs.getString("numero_mesa"));
                listaPagos.add(pago);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return listaPagos;
    }

    @Override
    public List<PagoDTO> buscarPagosPorDNI(String dni) throws RemoteException {
        List<PagoDTO> listaPagos = new ArrayList<>();

        String sql = "SELECT p.id_pago, p.id_pedido, pe.dni_cliente, p.monto, p.fecha_pago, mp.nombre_pago, m.numero_mesa "
                +
                "FROM Pago p " +
                "JOIN Metodo_Pago mp ON p.id_metodo_pago = mp.id_metodo_pago " +
                "JOIN Pedidos pe ON p.id_pedido = pe.id_pedido " +
                "JOIN Mesas m ON pe.id_mesa = m.id_mesa " +
                "WHERE pe.dni_cliente = ? " +
                "ORDER BY p.fecha_pago DESC";

        try (Connection cnx = conexion.obtenerConexion();
                PreparedStatement pst = cnx.prepareStatement(sql)) {

            pst.setString(1, dni);

            try (ResultSet rs = pst.executeQuery()) {

                while (rs.next()) {
                    PagoDTO pago = new PagoDTO();
                    pago.setId_pago(rs.getInt("id_pago"));
                    pago.setId_pedido(rs.getInt("id_pedido"));
                    pago.setDni_cliente(rs.getString("dni_cliente"));
                    pago.setMonto(rs.getBigDecimal("monto"));
                    pago.setFecha_pago(rs.getTimestamp("fecha_pago"));
                    pago.setNombre_metodo_pago(rs.getString("nombre_pago"));
                    pago.setNumero_mesa(rs.getString("numero_mesa"));
                    listaPagos.add(pago);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return listaPagos;
    }
}
