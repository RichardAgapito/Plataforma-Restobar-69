package Control;

import Interface.IMesa;
import DTO.MesaDTO;
import java.rmi.registry.LocateRegistry;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class MesaControl {

    private IMesa remoteObj;
    private final String serverAddress = "127.0.0.1";
    private final int serverPort = 3239;

    public MesaControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = LocateRegistry.getRegistry(serverAddress, serverPort);
            remoteObj = (IMesa) registry.lookup("mesa");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<MesaDTO> listarMesas() {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.listarMesas();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }

    public boolean agregarMesa(MesaDTO mesa) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.agregarMesa(mesa);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean unirMesa(int idMesaHija, int idMesaPadre) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.unirMesa(idMesaHija, idMesaPadre);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
