<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="../includes/header.jsp">
    <jsp:param name="menu" value="nuevo"/>
</jsp:include>

<div class="row justify-content-center">
    <div class="col-lg-9">

        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/sucursales">Sucursales</a></li>
                <li class="breadcrumb-item active">Registrar</li>
            </ol>
        </nav>

        <c:if test="${not empty error}">
            <div class="alert alert-danger alert-dismissible fade show">
                <i class="bi bi-exclamation-triangle-fill"></i> <c:out value="${error}"/>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <c:if test="${not empty errores}">
            <div class="alert alert-warning">
                <i class="bi bi-exclamation-circle-fill"></i>
                Corrige los campos marcados en rojo antes de continuar.
            </div>
        </c:if>

        <div class="card shadow-sm border-0">
            <div class="card-header card-header-bembos">
                <h5 class="mb-0"><i class="bi bi-shop"></i> Registrar nueva sucursal</h5>
            </div>
            <div class="card-body p-4">

                <form action="${pageContext.request.contextPath}/sucursales" method="post"
                      class="needs-validation" novalidate>

                    <!-- ===== Datos de la sucursal ===== -->
                    <h6 class="text-bembos fw-bold mb-3"><i class="bi bi-building"></i> Datos de la sucursal</h6>
                    <div class="row g-3">
                        <div class="col-md-8">
                            <label for="nombre" class="form-label">Nombre de la sucursal <span class="text-danger">*</span></label>
                            <input type="text" id="nombre" name="nombre" maxlength="100" required
                                   class="form-control ${not empty errores.nombre ? 'is-invalid' : ''}"
                                   placeholder="Ej. Bembos Larcomar" value="<c:out value='${sucursal.nombre}'/>">
                            <div class="invalid-feedback">
                                <c:out value="${not empty errores.nombre ? errores.nombre : 'El nombre de la sucursal es requerido.'}"/>
                            </div>
                        </div>

                        <div class="col-md-4">
                            <label for="fechaRegistro" class="form-label">Fecha de registro</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-calendar-event"></i></span>
                                <input type="text" id="fechaRegistro" class="form-control bg-body-secondary"
                                       value="${sucursal.fechaRegistroTexto}" readonly>
                            </div>
                            <div class="form-text">Tomada automáticamente del sistema.</div>
                        </div>
                    </div>

                    <!-- ===== Ubicación ===== -->
                    <h6 class="text-bembos fw-bold mt-4 mb-3"><i class="bi bi-geo-alt"></i> Ubicación</h6>
                    <div class="row g-3">
                        <div class="col-md-4">
                            <label for="region" class="form-label">Región <span class="text-danger">*</span></label>
                            <select id="region" name="region" required
                                    class="form-select ${not empty errores.region ? 'is-invalid' : ''}">
                                <option value="">-- Seleccione --</option>
                                <c:forEach var="r" items="${regiones}">
                                    <option value="${r}" ${r == sucursal.region ? 'selected' : ''}>${r}</option>
                                </c:forEach>
                            </select>
                            <div class="invalid-feedback">
                                <c:out value="${not empty errores.region ? errores.region : 'Seleccione una región.'}"/>
                            </div>
                        </div>

                        <div class="col-md-4">
                            <label for="provincia" class="form-label">Provincia <span class="text-danger">*</span></label>
                            <input type="text" id="provincia" name="provincia" maxlength="50" required
                                   class="form-control ${not empty errores.provincia ? 'is-invalid' : ''}"
                                   placeholder="Ej. Lima" value="<c:out value='${sucursal.provincia}'/>">
                            <div class="invalid-feedback">
                                <c:out value="${not empty errores.provincia ? errores.provincia : 'La provincia es requerida.'}"/>
                            </div>
                        </div>

                        <div class="col-md-4">
                            <label for="distrito" class="form-label">Distrito <span class="text-danger">*</span></label>
                            <input type="text" id="distrito" name="distrito" maxlength="50" required
                                   class="form-control ${not empty errores.distrito ? 'is-invalid' : ''}"
                                   placeholder="Ej. Miraflores" value="<c:out value='${sucursal.distrito}'/>">
                            <div class="invalid-feedback">
                                <c:out value="${not empty errores.distrito ? errores.distrito : 'El distrito es requerido.'}"/>
                            </div>
                        </div>

                        <div class="col-12">
                            <label for="direccion" class="form-label">Dirección <span class="text-danger">*</span></label>
                            <input type="text" id="direccion" name="direccion" maxlength="150" required
                                   class="form-control ${not empty errores.direccion ? 'is-invalid' : ''}"
                                   placeholder="Ej. Av. José Larco 1234" value="<c:out value='${sucursal.direccion}'/>">
                            <div class="invalid-feedback">
                                <c:out value="${not empty errores.direccion ? errores.direccion : 'La dirección es requerida.'}"/>
                            </div>
                        </div>
                    </div>

                    <!-- ===== Gerente ===== -->
                    <h6 class="text-bembos fw-bold mt-4 mb-3"><i class="bi bi-person-badge"></i> Gerente asignado</h6>
                    <div class="row g-3">
                        <div class="col-md-8">
                            <label for="gerente" class="form-label">Nombre completo del gerente <span class="text-danger">*</span></label>
                            <input type="text" id="gerente" name="gerente" maxlength="100" required
                                   pattern="[A-Za-zÁÉÍÓÚáéíóúÑñÜü ]{3,100}"
                                   class="form-control ${not empty errores.gerente ? 'is-invalid' : ''}"
                                   placeholder="Ej. Carlos Ramírez Soto" value="<c:out value='${sucursal.gerente}'/>">
                            <div class="invalid-feedback">
                                <c:out value="${not empty errores.gerente ? errores.gerente : 'Ingrese el nombre del gerente (solo letras, mínimo 3).'}"/>
                            </div>
                        </div>

                        <div class="col-md-4">
                            <label for="dniGerente" class="form-label">DNI del gerente <span class="text-danger">*</span></label>
                            <input type="text" id="dniGerente" name="dniGerente" maxlength="8" required
                                   pattern="\d{8}" inputmode="numeric"
                                   class="form-control ${not empty errores.dniGerente ? 'is-invalid' : ''}"
                                   placeholder="8 dígitos" value="<c:out value='${sucursal.dniGerente}'/>">
                            <div class="invalid-feedback">
                                <c:out value="${not empty errores.dniGerente ? errores.dniGerente : 'El DNI debe tener 8 dígitos.'}"/>
                            </div>
                        </div>
                    </div>

                    <!-- ===== Estado ===== -->
                    <h6 class="text-bembos fw-bold mt-4 mb-3"><i class="bi bi-toggle-on"></i> Estado de la sucursal</h6>
                    <div class="btn-group" role="group">
                        <input type="radio" class="btn-check" name="estado" id="estadoAbierto" value="true"
                               ${sucursal.estado ? 'checked' : ''}>
                        <label class="btn btn-outline-success" for="estadoAbierto">
                            <i class="bi bi-door-open"></i> Abierto
                        </label>

                        <input type="radio" class="btn-check" name="estado" id="estadoCerrado" value="false"
                               ${!sucursal.estado ? 'checked' : ''}>
                        <label class="btn btn-outline-danger" for="estadoCerrado">
                            <i class="bi bi-door-closed"></i> Cerrado
                        </label>
                    </div>

                    <hr class="my-4">

                    <div class="d-flex justify-content-end gap-2">
                        <a href="${pageContext.request.contextPath}/sucursales" class="btn btn-outline-secondary">
                            <i class="bi bi-x-lg"></i> Cancelar
                        </a>
                        <button type="submit" class="btn btn-bembos">
                            <i class="bi bi-save"></i> Registrar sucursal
                        </button>
                    </div>
                </form>

            </div>
        </div>
    </div>
</div>

<script>
    // Validación del lado del cliente con Bootstrap 5
    (() => {
        'use strict';
        document.querySelectorAll('.needs-validation').forEach(form => {
            form.addEventListener('submit', event => {
                // Quita los errores que vinieron del servidor para que Bootstrap revalide
                form.querySelectorAll('.is-invalid').forEach(el => el.classList.remove('is-invalid'));
                if (!form.checkValidity()) {
                    event.preventDefault();
                    event.stopPropagation();
                }
                form.classList.add('was-validated');
            });
        });
        // Solo permitir números en el DNI
        document.getElementById('dniGerente').addEventListener('input', e => {
            e.target.value = e.target.value.replace(/\D/g, '').slice(0, 8);
        });
    })();
</script>

<jsp:include page="../includes/footer.jsp"/>
