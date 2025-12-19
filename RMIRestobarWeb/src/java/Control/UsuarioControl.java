package Control;

import Interface.IUsuario;
import DTO.UsuarioDTO;
import java.rmi.registry.LocateRegistry;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class UsuarioControl {

    private IUsuario remoteObj;
    private final String serverAddress = "127.0.0.1";
    private final int serverPort = 3239;

    public UsuarioControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = LocateRegistry.getRegistry(serverAddress, serverPort);
            remoteObj = (IUsuario) registry.lookup("usuario");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public UsuarioDTO validarUsuario(String username, String password) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.validarUsuario(username, password);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public boolean existeUsuario(String nombreUsuario) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.existeUsuario(nombreUsuario);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean registrarUsuario(UsuarioDTO usuario) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.registrarUsuario(usuario);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<UsuarioDTO> listarTodosLosUsuarios() {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.listarTodosLosUsuarios();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }

    public boolean actualizarUsuario(UsuarioDTO usuario) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.actualizarUsuario(usuario);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean cambiarEstadoUsuario(int idUsuario, String nuevoEstado) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.cambiarEstadoUsuario(idUsuario, nuevoEstado);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
