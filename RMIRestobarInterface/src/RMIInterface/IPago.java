package Interface;

import DTO.PagoDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IPago extends Remote {
    PagoDTO obtenerPagoPorPedido(int idPedido) throws RemoteException;

    List<PagoDTO> listarTodosLosPagos() throws RemoteException;

    List<PagoDTO> buscarPagosPorDNI(String dni) throws RemoteException;
}
