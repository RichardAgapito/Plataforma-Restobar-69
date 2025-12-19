package DAO;

import DTO.ProductoDTO;
import Interface.IProducto;
import java.rmi.RemoteException;
import java.rmi.server.UnicastRemoteObject;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductoDAO extends UnicastRemoteObject implements IProducto {

    public ProductoDAO() throws RemoteException {
        super();
    }

    @Override
    public boolean agregarProducto(ProductoDTO producto) throws RemoteException {
        String sql = "INSERT INTO Productos (nombre_producto, precio_venta, id_categoria, stock, disponibilidad) VALUES (?, ?, ?, ?, ?)";
        try (Connection cnx = conexion.obtenerConexion();
                PreparedStatement pst = cnx.prepareStatement(sql)) {
            pst.setString(1, producto.getNombre_producto());
            pst.setBigDecimal(2, producto.getPrecio_venta());
            pst.setInt(3, producto.getId_categoria());
            pst.setInt(4, producto.getStock());
            pst.setBoolean(5, producto.isDisponibilidad());
            return pst.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<ProductoDTO> listarProductos() throws RemoteException {
        List<ProductoDTO> lista = new ArrayList<>();

        String sql = "SELECT p.*, c.nombre_categoria FROM Productos p " +
                "LEFT JOIN Categoria_Producto c ON p.id_categoria = c.id_categoria " +
                "ORDER BY p.nombre_producto";
        try (Connection cnx = conexion.obtenerConexion();
                Statement st = cnx.createStatement();
                ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                ProductoDTO prod = new ProductoDTO();
                prod.setId_producto(rs.getInt("id_producto"));
                prod.setNombre_producto(rs.getString("nombre_producto"));
                prod.setPrecio_venta(rs.getBigDecimal("precio_venta"));
                prod.setStock(rs.getInt("stock"));
                prod.setDisponibilidad(rs.getBoolean("disponibilidad"));
                prod.setId_categoria(rs.getInt("id_categoria"));
                prod.setNombre_categoria(rs.getString("nombre_categoria"));
                lista.add(prod);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    @Override
    public boolean actualizarProducto(ProductoDTO producto) throws RemoteException {
        String sql = "UPDATE Productos SET nombre_producto = ?, precio_venta = ?, id_categoria = ?, stock = ?, disponibilidad = ? WHERE id_producto = ?";
        try (Connection cnx = conexion.obtenerConexion();
                PreparedStatement pst = cnx.prepareStatement(sql)) {
            pst.setString(1, producto.getNombre_producto());
            pst.setBigDecimal(2, producto.getPrecio_venta());
            pst.setInt(3, producto.getId_categoria());
            pst.setInt(4, producto.getStock());
            pst.setBoolean(5, producto.isDisponibilidad());
            pst.setInt(6, producto.getId_producto());
            return pst.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean eliminarProducto(int idProducto) throws RemoteException {
        String sql = "DELETE FROM Productos WHERE id_producto = ?";
        try (Connection cnx = conexion.obtenerConexion();
                PreparedStatement pst = cnx.prepareStatement(sql)) {
            pst.setInt(1, idProducto);
            return pst.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public ProductoDTO buscarPorId(int idProducto) throws RemoteException {
        ProductoDTO producto = null;
        String sql = "SELECT * FROM Productos WHERE id_producto = ?";
        try (Connection cnx = conexion.obtenerConexion();
                PreparedStatement pst = cnx.prepareStatement(sql)) {

            pst.setInt(1, idProducto);

            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    producto = new ProductoDTO();
                    producto.setId_producto(rs.getInt("id_producto"));
                    producto.setNombre_producto(rs.getString("nombre_producto"));
                    producto.setPrecio_venta(rs.getBigDecimal("precio_venta"));
                    producto.setStock(rs.getInt("stock"));
                    producto.setDisponibilidad(rs.getBoolean("disponibilidad"));
                    producto.setId_categoria(rs.getInt("id_categoria"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return producto;
    }

    @Override
    public List<ProductoDTO> listarProductosActivos() throws RemoteException {
        List<ProductoDTO> lista = new ArrayList<>();

        String sql = "SELECT p.*, c.nombre_categoria FROM Productos p " +
                "LEFT JOIN Categoria_Producto c ON p.id_categoria = c.id_categoria " +
                "WHERE p.disponibilidad = 1 " +
                "ORDER BY p.nombre_producto";
        try (Connection cnx = conexion.obtenerConexion();
                Statement st = cnx.createStatement();
                ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                ProductoDTO prod = new ProductoDTO();
                prod.setId_producto(rs.getInt("id_producto"));
                prod.setNombre_producto(rs.getString("nombre_producto"));
                prod.setPrecio_venta(rs.getBigDecimal("precio_venta"));
                prod.setStock(rs.getInt("stock"));
                prod.setDisponibilidad(rs.getBoolean("disponibilidad"));
                prod.setId_categoria(rs.getInt("id_categoria"));
                prod.setNombre_categoria(rs.getString("nombre_categoria"));
                lista.add(prod);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }
}
