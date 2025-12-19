package Control;

import Interface.ICategoriaProducto;
import DTO.CategoriaProductoDTO;
import java.rmi.registry.LocateRegistry;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class CategoriaControl {

    private ICategoriaProducto remoteObj;
    private final String serverAddress = "127.0.0.1";
    private final int serverPort = 3239;

    public CategoriaControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = LocateRegistry.getRegistry(serverAddress, serverPort);
            remoteObj = (ICategoriaProducto) registry.lookup("categoria");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<CategoriaProductoDTO> listarCategorias() {
        try {
            if (remoteObj == null) conectar();
            return remoteObj.listarCategorias();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }
}
