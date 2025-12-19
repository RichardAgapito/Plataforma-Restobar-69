package Interface;

import DTO.metodoPagoDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface ImetodoPago extends Remote {
    List<metodoPagoDTO> listarMetodosDePago() throws RemoteException;
}
