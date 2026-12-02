package pe.bembos.dao.impl;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import pe.bembos.config.Conexion;
import pe.bembos.dao.SucursalDAO;
import pe.bembos.model.Sucursal;

/**
 * Implementación JDBC del DAO de Sucursal.
 * Usa PreparedStatement (evita inyección SQL) y try-with-resources (cierra conexiones).
 */
public class SucursalDAOImpl implements SucursalDAO {

    private static final String SQL_INSERTAR =
            "INSERT INTO sucursal (nombre, region, provincia, distrito, direccion, fecha_registro, "
            + "gerente, dni_gerente, estado) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

    private static final String SQL_LISTAR =
            "SELECT id_sucursal, nombre, region, provincia, distrito, direccion, fecha_registro, "
            + "gerente, dni_gerente, estado FROM sucursal ORDER BY fecha_registro DESC, id_sucursal DESC";

    private static final String SQL_EXISTE_NOMBRE =
            "SELECT COUNT(*) FROM sucursal WHERE LOWER(nombre) = LOWER(?)";

    @Override
    public boolean registrar(Sucursal s) throws Exception {
        try (Connection cn = Conexion.getConexion();
             PreparedStatement ps = cn.prepareStatement(SQL_INSERTAR)) {
            ps.setString(1, s.getNombre());
            ps.setString(2, s.getRegion());
            ps.setString(3, s.getProvincia());
            ps.setString(4, s.getDistrito());
            ps.setString(5, s.getDireccion());
            ps.setDate(6, Date.valueOf(s.getFechaRegistro()));
            ps.setString(7, s.getGerente());
            ps.setString(8, s.getDniGerente());
            ps.setBoolean(9, s.isEstado());
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public List<Sucursal> listar() throws Exception {
        List<Sucursal> lista = new ArrayList<>();
        try (Connection cn = Conexion.getConexion();
             PreparedStatement ps = cn.prepareStatement(SQL_LISTAR);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Sucursal s = new Sucursal();
                s.setIdSucursal(rs.getInt("id_sucursal"));
                s.setNombre(rs.getString("nombre"));
                s.setRegion(rs.getString("region"));
                s.setProvincia(rs.getString("provincia"));
                s.setDistrito(rs.getString("distrito"));
                s.setDireccion(rs.getString("direccion"));
                s.setFechaRegistro(rs.getDate("fecha_registro").toLocalDate());
                s.setGerente(rs.getString("gerente"));
                s.setDniGerente(rs.getString("dni_gerente"));
                s.setEstado(rs.getBoolean("estado"));
                lista.add(s);
            }
        }
        return lista;
    }

    @Override
    public boolean existeNombre(String nombre) throws Exception {
        try (Connection cn = Conexion.getConexion();
             PreparedStatement ps = cn.prepareStatement(SQL_EXISTE_NOMBRE)) {
            ps.setString(1, nombre);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        }
    }
}
