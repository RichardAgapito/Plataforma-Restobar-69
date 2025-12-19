package servicio;

import DAO.*;
import java.rmi.registry.LocateRegistry;
import java.rmi.registry.Registry;

public class RMIRestobarServidor {
    public static void main(String[] args) {
        try {
            // Puerto RMI
            int puerto = 3239;
            Registry registry = LocateRegistry.createRegistry(puerto);

            // Instanciar DAOs (Objetos Remotos)
            CategoriaProductoDAO categoriaDAO = new CategoriaProductoDAO();
            MesaDAO mesaDAO = new MesaDAO();
            PagoDAO pagoDAO = new PagoDAO();
            PedidoDAO pedidoDAO = new PedidoDAO();
            UsuarioDAO usuarioDAO = new UsuarioDAO();
            metodoPagoDAO metodoPagoDAO = new metodoPagoDAO();
            ProductoDAO productoDAO = new ProductoDAO();

            // Publicar servicios
            registry.rebind("categoria", categoriaDAO);
            registry.rebind("mesa", mesaDAO);
            registry.rebind("pago", pagoDAO);
            registry.rebind("pedido", pedidoDAO);
            registry.rebind("usuario", usuarioDAO);
            registry.rebind("metodoPago", metodoPagoDAO);
            registry.rebind("producto", productoDAO);

            System.out.println("Servidor RMI Restobar iniciado en el puerto " + puerto);
            System.out.println("Servicios disponibles:");
            System.out.println("- categoria");
            System.out.println("- mesa");
            System.out.println("- pago");
            System.out.println("- pedido");
            System.out.println("- usuario");
            System.out.println("- metodoPago");
            System.out.println("- producto");

        } catch (Exception e) {
            System.err.println("Error en el servidor RMI:");
            e.printStackTrace();
        }
    }
}
