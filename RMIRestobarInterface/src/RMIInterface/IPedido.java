package Interface;

import DTO.DetallePedidoDTO;
import DTO.PedidoDTO;
import java.rmi.Remote;
import java.rmi.RemoteException;
import java.util.List;

public interface IPedido extends Remote {
    boolean pagarPedidoYLiberarMesa(int idPedido, int idMesa, int idMetodoPago, double monto) throws RemoteException;

    PedidoDTO obtenerOCrearPedidoActivo(int idMesa) throws RemoteException;

    boolean confirmarPedidoYocuparMesa(int idPedido, int idMesa, String dni) throws RemoteException;

    PedidoDTO obtenerPedidoPorId(int idPedido) throws RemoteException;

    List<DetallePedidoDTO> obtenerDetallesDePedido(int idPedido) throws RemoteException;

    boolean agregarProductoAPedido(int idPedido, int idProducto, int cantidad, double precioUnitario)
            throws RemoteException;

    boolean eliminarProductoDePedido(int idDetalle) throws RemoteException;

    boolean actualizarCantidadProducto(int idDetalle, int nuevaCantidad) throws RemoteException;

    boolean cancelarPedidoConfirmado(int idPedido, int idMesa) throws RemoteException;
}
