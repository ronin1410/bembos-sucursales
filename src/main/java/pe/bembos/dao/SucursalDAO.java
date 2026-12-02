package pe.bembos.dao;

import java.util.List;
import pe.bembos.model.Sucursal;

/**
 * Interfaz DAO: define las operaciones de acceso a datos para Sucursal.
 * El controlador depende de esta interfaz, no de la implementación.
 */
public interface SucursalDAO {

    /** Inserta una sucursal. Devuelve true si se registró correctamente. */
    boolean registrar(Sucursal sucursal) throws Exception;

    /** Devuelve todas las sucursales ordenadas por fecha de registro (más recientes primero). */
    List<Sucursal> listar() throws Exception;

    /** Verifica si ya existe una sucursal con el mismo nombre. */
    boolean existeNombre(String nombre) throws Exception;
}
