package Test;

import Control.UsuarioControl;
import DTO.UsuarioDTO;

public class TestRMIConnection {
    public static void main(String[] args) {
        System.out.println("=== INICIANDO TEST DE CONEXIÓN RMI ===");

        try {
            System.out.println("1. Instanciando UsuarioControl...");
            UsuarioControl usuarioControl = new UsuarioControl();
            System.out.println("   -> Control instanciado correctamente.");

            System.out.println("2. Probando conexión RMI (validarUsuario)...");
            // Intentamos validar con credenciales vacías o ficticias solo para ver si
            // conecta
            // No importa si devuelve null, lo que importa es que NO lance RemoteException
            UsuarioDTO usuario = usuarioControl.validarUsuario("test_connectivity", "test");

            System.out.println("   -> Llamada RMI completada sin errores de conexión.");

            if (usuario == null) {
                System.out.println("   -> Resultado: Usuario no encontrado (Esperado si las credenciales son falsas).");
            } else {
                System.out.println("   -> Resultado: Usuario encontrado: " + usuario.getNombre());
            }

            System.out.println("=== TEST FINALIZADO CON ÉXITO: LA CONEXIÓN RMI FUNCIONA ===");

        } catch (Exception e) {
            System.err.println("=== ERROR CRÍTICO DURANTE EL TEST ===");
            System.err.println("No se pudo conectar con el Servidor RMI o hubo un error en la lógica.");
            System.err.println("Asegúrate de que RMIRestobarServidor esté ejecutándose.");
            e.printStackTrace();
        }
    }
}
