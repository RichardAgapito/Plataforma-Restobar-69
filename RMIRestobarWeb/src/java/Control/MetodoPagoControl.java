package Control;

import Interface.ImetodoPago;
import DTO.metodoPagoDTO;
import java.rmi.registry.LocateRegistry;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class MetodoPagoControl {

    private ImetodoPago remoteObj;
    private final String serverAddress = "127.0.0.1";
    private final int serverPort = 3239;

    public MetodoPagoControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = LocateRegistry.getRegistry(serverAddress, serverPort);
            remoteObj = (ImetodoPago) registry.lookup("metodoPago");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<metodoPagoDTO> listarMetodosDePago() {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.listarMetodosDePago();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }
}
