package pe.bembos.model;

import java.time.LocalDate;

/**
 * Entidad (JavaBean) que representa una sucursal de Bembos.
 */
public class Sucursal {

    private int idSucursal;
    private String nombre;
    private String region;
    private String provincia;
    private String distrito;
    private String direccion;
    private LocalDate fechaRegistro;
    private String gerente;
    private String dniGerente;
    private boolean estado; // true: abierto, false: cerrado

    public Sucursal() {
    }

    public Sucursal(String nombre, String region, String provincia, String distrito, String direccion,
                    LocalDate fechaRegistro, String gerente, String dniGerente, boolean estado) {
        this.nombre = nombre;
        this.region = region;
        this.provincia = provincia;
        this.distrito = distrito;
        this.direccion = direccion;
        this.fechaRegistro = fechaRegistro;
        this.gerente = gerente;
        this.dniGerente = dniGerente;
        this.estado = estado;
    }

    public int getIdSucursal() { return idSucursal; }
    public void setIdSucursal(int idSucursal) { this.idSucursal = idSucursal; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public String getRegion() { return region; }
    public void setRegion(String region) { this.region = region; }

    public String getProvincia() { return provincia; }
    public void setProvincia(String provincia) { this.provincia = provincia; }

    public String getDistrito() { return distrito; }
    public void setDistrito(String distrito) { this.distrito = distrito; }

    public String getDireccion() { return direccion; }
    public void setDireccion(String direccion) { this.direccion = direccion; }

    public LocalDate getFechaRegistro() { return fechaRegistro; }
    public void setFechaRegistro(LocalDate fechaRegistro) { this.fechaRegistro = fechaRegistro; }

    public String getGerente() { return gerente; }
    public void setGerente(String gerente) { this.gerente = gerente; }

    public String getDniGerente() { return dniGerente; }
    public void setDniGerente(String dniGerente) { this.dniGerente = dniGerente; }

    public boolean isEstado() { return estado; }
    public void setEstado(boolean estado) { this.estado = estado; }

    /** Texto legible del estado para mostrar en la vista. */
    public String getEstadoTexto() {
        return estado ? "Abierto" : "Cerrado";
    }

    /** Fecha en formato dd/MM/yyyy para la vista (JSTL no formatea LocalDate). */
    public String getFechaRegistroTexto() {
        if (fechaRegistro == null) return "";
        return String.format("%02d/%02d/%d",
                fechaRegistro.getDayOfMonth(), fechaRegistro.getMonthValue(), fechaRegistro.getYear());
    }
}
