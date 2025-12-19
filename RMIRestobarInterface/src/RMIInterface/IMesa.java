package Interface;

import DTO.MesaDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IMesa extends Remote {
    List<MesaDTO> listarMesas() throws RemoteException;

    boolean agregarMesa(MesaDTO mesa) throws RemoteException;

    boolean unirMesa(int idMesaHija, int idMesaPadre) throws RemoteException;
}
