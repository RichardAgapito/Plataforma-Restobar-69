package Interface;

import DTO.UsuarioDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IUsuario extends Remote {
    UsuarioDTO validarUsuario(String username, String password) throws RemoteException;

    boolean existeUsuario(String nombreUsuario) throws RemoteException;

    boolean registrarUsuario(UsuarioDTO usuario) throws RemoteException;

    List<UsuarioDTO> listarTodosLosUsuarios() throws RemoteException;

    boolean actualizarUsuario(UsuarioDTO usuario) throws RemoteException;

    boolean cambiarEstadoUsuario(int idUsuario, String nuevoEstado) throws RemoteException;
}
