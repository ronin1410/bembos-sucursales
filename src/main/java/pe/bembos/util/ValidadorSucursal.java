package pe.bembos.util;

import java.util.LinkedHashMap;
import java.util.Map;
import pe.bembos.model.Sucursal;

/**
 * Validación del lado del servidor. Aunque el formulario valida con Bootstrap/HTML5,
 * nunca se debe confiar solo en el navegador: el Servlet siempre revalida aquí.
 */
public final class ValidadorSucursal {

    private ValidadorSucursal() {
    }

    /**
     * Devuelve un mapa campo -> mensaje de error. Si está vacío, la sucursal es válida.
     */
    public static Map<String, String> validar(Sucursal s) {
        Map<String, String> errores = new LinkedHashMap<>();

        if (vacio(s.getNombre())) {
            errores.put("nombre", "El nombre de la sucursal es requerido.");
        } else if (s.getNombre().length() > 100) {
            errores.put("nombre", "El nombre no debe superar los 100 caracteres.");
        }

        if (vacio(s.getRegion())) {
            errores.put("region", "La región es requerida.");
        }

        if (vacio(s.getProvincia())) {
            errores.put("provincia", "La provincia es requerida.");
        } else if (s.getProvincia().length() > 50) {
            errores.put("provincia", "La provincia no debe superar los 50 caracteres.");
        }

        if (vacio(s.getDistrito())) {
            errores.put("distrito", "El distrito es requerido.");
        } else if (s.getDistrito().length() > 50) {
            errores.put("distrito", "El distrito no debe superar los 50 caracteres.");
        }

        if (vacio(s.getDireccion())) {
            errores.put("direccion", "La dirección es requerida.");
        } else if (s.getDireccion().length() > 150) {
            errores.put("direccion", "La dirección no debe superar los 150 caracteres.");
        }

        if (s.getFechaRegistro() == null) {
            errores.put("fechaRegistro", "La fecha de registro es requerida.");
        }

        if (vacio(s.getGerente())) {
            errores.put("gerente", "El nombre del gerente es requerido.");
        } else if (!s.getGerente().matches("^[A-Za-zÁÉÍÓÚáéíóúÑñÜü ]{3,100}$")) {
            errores.put("gerente", "El nombre del gerente solo debe contener letras (mínimo 3).");
        }

        if (vacio(s.getDniGerente())) {
            errores.put("dniGerente", "El DNI del gerente es requerido.");
        } else if (!s.getDniGerente().matches("^\\d{8}$")) {
            errores.put("dniGerente", "El DNI debe tener exactamente 8 dígitos numéricos.");
        }

        return errores;
    }

    private static boolean vacio(String valor) {
        return valor == null || valor.trim().isEmpty();
    }
}
