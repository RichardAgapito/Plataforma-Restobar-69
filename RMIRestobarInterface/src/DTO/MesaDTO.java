package DTO;

import java.io.Serializable;

public class MesaDTO implements Serializable {
    private static final long serialVersionUID = 1L;
    private int id_mesa;
    private String numero_mesa;
    private int capacidad;
    private char estado; // 'L': Libre, 'O': Ocupada
    private Integer id_mesa_padre;
    private String nombreMesaPadre;

    public MesaDTO() {
    }

    public int getId_mesa() {
        return id_mesa;
    }

    public void setId_mesa(int id_mesa) {
        this.id_mesa = id_mesa;
    }

    public String getNumero_mesa() {
        return numero_mesa;
    }

    public void setNumero_mesa(String numero_mesa) {
        this.numero_mesa = numero_mesa;
    }

    public int getCapacidad() {
        return capacidad;
    }

    public void setCapacidad(int capacidad) {
        this.capacidad = capacidad;
    }

    public char getEstado() {
        return estado;
    }

    public void setEstado(char estado) {
        this.estado = estado;
    }

    public Integer getId_mesa_padre() {
        return id_mesa_padre;
    }

    public void setId_mesa_padre(Integer id_mesa_padre) {
        this.id_mesa_padre = id_mesa_padre;
    }

    public String getNombreMesaPadre() {
        return nombreMesaPadre;
    }

    public void setNombreMesaPadre(String nombreMesaPadre) {
        this.nombreMesaPadre = nombreMesaPadre;
    }

    public String getEstadoDescripcion() {
        return (estado == 'L') ? "Libre" : "Ocupada";
    }
}
