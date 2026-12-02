package pe.bembos.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import pe.bembos.dao.SucursalDAO;
import pe.bembos.dao.impl.SucursalDAOImpl;
import pe.bembos.model.Sucursal;
import pe.bembos.util.ValidadorSucursal;

/**
 * Controlador de Sucursales.
 *  GET  /sucursales                 -> listar
 *  GET  /sucursales?accion=nuevo    -> mostrar formulario de registro
 *  POST /sucursales                 -> registrar (con validación)
 */
@WebServlet(name = "SucursalServlet", urlPatterns = {"/sucursales"})
public class SucursalServlet extends HttpServlet {

    private static final String VISTA_LISTAR = "/WEB-INF/views/sucursal/listar.jsp";
    private static final String VISTA_REGISTRAR = "/WEB-INF/views/sucursal/registrar.jsp";

    /** Regiones del Perú para el combo del formulario. */
    public static final List<String> REGIONES = Arrays.asList(
            "Amazonas", "Áncash", "Apurímac", "Arequipa", "Ayacucho", "Cajamarca", "Callao",
            "Cusco", "Huancavelica", "Huánuco", "Ica", "Junín", "La Libertad", "Lambayeque",
            "Lima", "Loreto", "Madre de Dios", "Moquegua", "Pasco", "Piura", "Puno",
            "San Martín", "Tacna", "Tumbes", "Ucayali");

    private SucursalDAO dao;

    @Override
    public void init() {
        dao = new SucursalDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String accion = req.getParameter("accion");
        if ("nuevo".equals(accion)) {
            mostrarFormulario(req, resp, new Sucursal(), null);
        } else {
            listar(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        registrar(req, resp);
    }

    // ------------------------------------------------------------------ LISTAR
    private void listar(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            req.setAttribute("sucursales", dao.listar());
        } catch (Exception e) {
            req.setAttribute("error", "No se pudo obtener la lista de sucursales: " + e.getMessage());
        }
        // Mensaje flash de registro exitoso (patrón Post/Redirect/Get)
        Object exito = req.getSession().getAttribute("exito");
        if (exito != null) {
            req.setAttribute("exito", exito);
            req.getSession().removeAttribute("exito");
        }
        req.getRequestDispatcher(VISTA_LISTAR).forward(req, resp);
    }

    // --------------------------------------------------------------- REGISTRAR
    private void registrar(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // 1. Leer parámetros. La fecha NO viene del formulario: se toma del sistema.
        Sucursal s = new Sucursal(
                limpiar(req.getParameter("nombre")),
                limpiar(req.getParameter("region")),
                limpiar(req.getParameter("provincia")),
                limpiar(req.getParameter("distrito")),
                limpiar(req.getParameter("direccion")),
                LocalDate.now(),
                limpiar(req.getParameter("gerente")),
                limpiar(req.getParameter("dniGerente")),
                "true".equals(req.getParameter("estado")));

        // 2. Validar en el servidor
        Map<String, String> errores = ValidadorSucursal.validar(s);

        // Región debe pertenecer a la lista oficial
        if (!errores.containsKey("region") && !REGIONES.contains(s.getRegion())) {
            errores.put("region", "Seleccione una región válida.");
        }

        try {
            if (!errores.containsKey("nombre") && dao.existeNombre(s.getNombre())) {
                errores.put("nombre", "Ya existe una sucursal registrada con ese nombre.");
            }

            if (!errores.isEmpty()) {
                mostrarFormulario(req, resp, s, errores);
                return;
            }

            // 3. Registrar mediante el DAO
            if (dao.registrar(s)) {
                req.getSession().setAttribute("exito",
                        "La sucursal \"" + s.getNombre() + "\" se registró correctamente.");
                resp.sendRedirect(req.getContextPath() + "/sucursales");
            } else {
                req.setAttribute("error", "No se pudo registrar la sucursal.");
                mostrarFormulario(req, resp, s, null);
            }
        } catch (Exception e) {
            req.setAttribute("error", "Error al acceder a la base de datos: " + e.getMessage());
            mostrarFormulario(req, resp, s, errores);
        }
    }

    private void mostrarFormulario(HttpServletRequest req, HttpServletResponse resp,
                                   Sucursal s, Map<String, String> errores)
            throws ServletException, IOException {
        if (s.getFechaRegistro() == null) {
            s.setFechaRegistro(LocalDate.now());
        }
        if (s.getNombre() == null) {
            s.setEstado(true); // por defecto: abierta
        }
        req.setAttribute("sucursal", s);
        req.setAttribute("errores", errores);
        req.setAttribute("regiones", REGIONES);
        req.getRequestDispatcher(VISTA_REGISTRAR).forward(req, resp);
    }

    private static String limpiar(String valor) {
        return valor == null ? null : valor.trim();
    }
}
