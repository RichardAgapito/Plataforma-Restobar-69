package Interface;

import DTO.CategoriaProductoDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface ICategoriaProducto extends Remote {
    List<CategoriaProductoDTO> listarCategorias() throws RemoteException;
}
