package DAO;

import DTO.metodoPagoDTO;
import Interface.ImetodoPago;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class metodoPagoDAO extends UnicastRemoteObject implements ImetodoPago {

    public metodoPagoDAO() throws RemoteException {
        super();
    }

    @Override
    public List<metodoPagoDTO> listarMetodosDePago() throws RemoteException {
        List<metodoPagoDTO> metodos = new ArrayList<>();
        String sql = "SELECT id_metodo_pago, nombre_pago FROM Metodo_Pago ORDER BY nombre_pago";
        try (Connection cnx = conexion.obtenerConexion();
                PreparedStatement pst = cnx.prepareStatement(sql);
                ResultSet rs = pst.executeQuery()) {
            while (rs.next()) {
                metodoPagoDTO metodo = new metodoPagoDTO();
                metodo.setId_metodo_pago(rs.getInt("id_metodo_pago"));
                metodo.setNombre_pago(rs.getString("nombre_pago"));
                metodos.add(metodo);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return metodos;
    }
}
