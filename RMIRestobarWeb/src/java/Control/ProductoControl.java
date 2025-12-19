package Control;

import Interface.IProducto;
import DTO.ProductoDTO;
import java.rmi.registry.LocateRegistry;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class ProductoControl {

    private IProducto remoteObj;
    private final String serverAddress = "127.0.0.1";
    private final int serverPort = 3239;

    public ProductoControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = LocateRegistry.getRegistry(serverAddress, serverPort);
            remoteObj = (IProducto) registry.lookup("producto");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public boolean agregarProducto(ProductoDTO producto) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.agregarProducto(producto);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<ProductoDTO> listarProductos() {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.listarProductos();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }

    public boolean actualizarProducto(ProductoDTO producto) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.actualizarProducto(producto);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean eliminarProducto(int idProducto) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.eliminarProducto(idProducto);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public ProductoDTO buscarPorId(int idProducto) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.buscarPorId(idProducto);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<ProductoDTO> listarProductosActivos() {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.listarProductosActivos();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }
}
