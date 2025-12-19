package DAO;

import DTO.MesaDTO;
import Interface.IMesa;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class MesaDAO extends UnicastRemoteObject implements IMesa {

    public MesaDAO() throws RemoteException {
        super();
    }

    @Override
    public List<MesaDTO> listarMesas() throws RemoteException {
        List<MesaDTO> lista = new ArrayList<>();
        String sql = "SELECT m1.id_mesa, m1.numero_mesa, m1.capacidad, m1.estado, m1.id_mesa_padre, m2.numero_mesa AS nombre_mesa_padre "
                +
                "FROM Mesas m1 LEFT JOIN Mesas m2 ON m1.id_mesa_padre = m2.id_mesa " +
                "ORDER BY m1.numero_mesa";

        try (Connection cnx = conexion.obtenerConexion();
                PreparedStatement pst = cnx.prepareStatement(sql);
                ResultSet rs = pst.executeQuery()) {

            if (cnx == null)
                return lista;

            while (rs.next()) {
                MesaDTO mesa = new MesaDTO();
                mesa.setId_mesa(rs.getInt("id_mesa"));
                mesa.setNumero_mesa(rs.getString("numero_mesa"));
                mesa.setCapacidad(rs.getInt("capacidad"));
                mesa.setEstado(rs.getString("estado").charAt(0));

                int idPadre = rs.getInt("id_mesa_padre");
                if (!rs.wasNull()) {
                    mesa.setId_mesa_padre(idPadre);
                }

                mesa.setNombreMesaPadre(rs.getString("nombre_mesa_padre"));
                lista.add(mesa);
            }
        } catch (SQLException | NullPointerException e) {
            e.printStackTrace();
        }
        return lista;
    }

    @Override
    public boolean agregarMesa(MesaDTO mesa) throws RemoteException {
        String sql = "INSERT INTO Mesas (numero_mesa, capacidad, estado) VALUES (?, ?, ?)";
        try (Connection cnx = conexion.obtenerConexion();
                PreparedStatement pst = cnx.prepareStatement(sql)) {
            if (cnx == null)
                return false;
            pst.setString(1, mesa.getNumero_mesa());
            pst.setInt(2, mesa.getCapacidad());
            pst.setString(3, String.valueOf(mesa.getEstado()));
            return pst.executeUpdate() > 0;
        } catch (SQLException | NullPointerException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean unirMesa(int idMesaHija, int idMesaPadre) throws RemoteException {
        String sql = "UPDATE Mesas SET id_mesa_padre = ? WHERE id_mesa = ?";
        try (Connection cnx = conexion.obtenerConexion();
                PreparedStatement pst = cnx.prepareStatement(sql)) {
            if (cnx == null)
                return false;
            if (idMesaPadre == 0) {
                pst.setNull(1, java.sql.Types.INTEGER);
            } else {
                pst.setInt(1, idMesaPadre);
            }
            pst.setInt(2, idMesaHija);
            return pst.executeUpdate() > 0;
        } catch (SQLException | NullPointerException e) {
            e.printStackTrace();
            return false;
        }
    }
}
