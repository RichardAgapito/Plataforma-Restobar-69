package Control;

import Interface.IPedido;
import DTO.PedidoDTO;
import DTO.DetallePedidoDTO;
import java.rmi.registry.LocateRegistry;
import java.rmi.registry.Registry;
import java.util.ArrayList;
import java.util.List;

public class PedidoControl {

    private IPedido remoteObj;
    private final String serverAddress = "127.0.0.1";
    private final int serverPort = 3239;

    public PedidoControl() {
        conectar();
    }

    private void conectar() {
        try {
            Registry registry = LocateRegistry.getRegistry(serverAddress, serverPort);
            remoteObj = (IPedido) registry.lookup("pedido");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public boolean pagarPedidoYLiberarMesa(int idPedido, int idMesa, int idMetodoPago, double monto) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.pagarPedidoYLiberarMesa(idPedido, idMesa, idMetodoPago, monto);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public PedidoDTO obtenerOCrearPedidoActivo(int idMesa) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.obtenerOCrearPedidoActivo(idMesa);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public boolean confirmarPedidoYocuparMesa(int idPedido, int idMesa, String dni) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.confirmarPedidoYocuparMesa(idPedido, idMesa, dni);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public PedidoDTO obtenerPedidoPorId(int idPedido) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.obtenerPedidoPorId(idPedido);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<DetallePedidoDTO> obtenerDetallesDePedido(int idPedido) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.obtenerDetallesDePedido(idPedido);
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }

    public boolean agregarProductoAPedido(int idPedido, int idProducto, int cantidad, double precioUnitario) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.agregarProductoAPedido(idPedido, idProducto, cantidad, precioUnitario);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean eliminarProductoDePedido(int idDetalle) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.eliminarProductoDePedido(idDetalle);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean actualizarCantidadProducto(int idDetalle, int nuevaCantidad) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.actualizarCantidadProducto(idDetalle, nuevaCantidad);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean cancelarPedidoConfirmado(int idPedido, int idMesa) {
        try {
            if (remoteObj == null)
                conectar();
            return remoteObj.cancelarPedidoConfirmado(idPedido, idMesa);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
