package Control;

import Interface.IPago;
import DTO.PagoDTO;
import java.rmi.registry.LocateRegistry;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class PagoControl {

    private IPago remoteObj;
    private final String serverAddress = "127.0.0.1";
    private final int serverPort = 3239;

    public PagoControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = LocateRegistry.getRegistry(serverAddress, serverPort);
            remoteObj = (IPago) registry.lookup("pago");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public PagoDTO obtenerPagoPorPedido(int idPedido) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.obtenerPagoPorPedido(idPedido);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<PagoDTO> listarTodosLosPagos() {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.listarTodosLosPagos();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }

    public List<PagoDTO> buscarPagosPorDNI(String dni) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.buscarPagosPorDNI(dni);
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }
}
