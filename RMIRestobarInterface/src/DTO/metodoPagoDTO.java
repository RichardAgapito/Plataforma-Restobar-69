package DTO;

import java.io.Serializable;

public class metodoPagoDTO implements Serializable {
    private static final long serialVersionUID = 1L;
    private int id_metodo_pago;
    private String nombre_pago;

    public int getId_metodo_pago() {
        return id_metodo_pago;
    }

    public void setId_metodo_pago(int id_metodo_pago) {
        this.id_metodo_pago = id_metodo_pago;
    }

    public String getNombre_pago() {
        return nombre_pago;
    }

    public void setNombre_pago(String nombre_pago) {
        this.nombre_pago = nombre_pago;
    }
}
