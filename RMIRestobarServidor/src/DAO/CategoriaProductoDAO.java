package DAO;

import DTO.CategoriaProductoDTO;
import Interface.ICategoriaProducto;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CategoriaProductoDAO extends UnicastRemoteObject implements ICategoriaProducto {

    public CategoriaProductoDAO() throws RemoteException {
        super();
    }

    @Override
    public List<CategoriaProductoDTO> listarCategorias() throws RemoteException {
        List<CategoriaProductoDTO> lista = new ArrayList<>();
        String sql = "SELECT * FROM Categoria_Producto ORDER BY nombre_categoria";
        try (Connection cnx = conexion.obtenerConexion();
                Statement st = cnx.createStatement();
                ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                CategoriaProductoDTO cat = new CategoriaProductoDTO();
                cat.setId_categoria(rs.getInt("id_categoria"));
                cat.setNombre_categoria(rs.getString("nombre_categoria"));
                lista.add(cat);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }
}
