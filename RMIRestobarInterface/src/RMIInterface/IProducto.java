package Interface;

import DTO.ProductoDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IProducto extends Remote {
    boolean agregarProducto(ProductoDTO producto) throws RemoteException;

    List<ProductoDTO> listarProductos() throws RemoteException;

    boolean actualizarProducto(ProductoDTO producto) throws RemoteException;

    boolean eliminarProducto(int idProducto) throws RemoteException;

    ProductoDTO buscarPorId(int idProducto) throws RemoteException;

    List<ProductoDTO> listarProductosActivos() throws RemoteException;
}
