<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<jsp:include page="../includes/header.jsp">
    <jsp:param name="menu" value="listar"/>
</jsp:include>

<!-- Contadores -->
<c:set var="abiertas" value="0"/>
<c:forEach var="s" items="${sucursales}">
    <c:if test="${s.estado}"><c:set var="abiertas" value="${abiertas + 1}"/></c:if>
</c:forEach>

<div class="d-flex flex-wrap justify-content-between align-items-center mb-3 gap-2">
    <div>
        <h3 class="fw-bold text-bembos mb-0"><i class="bi bi-shop-window"></i> Sucursales a nivel nacional</h3>
        <p class="text-muted mb-0">Gestión de locales de la marca Bembos</p>
    </div>
    <a href="${pageContext.request.contextPath}/sucursales?accion=nuevo" class="btn btn-bembos">
        <i class="bi bi-plus-lg"></i> Nueva sucursal
    </a>
</div>

<c:if test="${not empty exito}">
    <div class="alert alert-success alert-dismissible fade show">
        <i class="bi bi-check-circle-fill"></i> <c:out value="${exito}"/>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>
<c:if test="${not empty error}">
    <div class="alert alert-danger">
        <i class="bi bi-exclamation-triangle-fill"></i> <c:out value="${error}"/>
    </div>
</c:if>

<div class="row g-3 mb-4">
    <div class="col-md-4">
        <div class="card border-0 shadow-sm stat-card">
            <div class="card-body d-flex align-items-center gap-3">
                <i class="bi bi-shop fs-2 text-bembos"></i>
                <div><div class="text-muted small">Total</div><div class="fs-4 fw-bold">${fn:length(sucursales)}</div></div>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="card border-0 shadow-sm stat-card">
            <div class="card-body d-flex align-items-center gap-3">
                <i class="bi bi-door-open fs-2 text-success"></i>
                <div><div class="text-muted small">Abiertas</div><div class="fs-4 fw-bold">${abiertas}</div></div>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="card border-0 shadow-sm stat-card">
            <div class="card-body d-flex align-items-center gap-3">
                <i class="bi bi-door-closed fs-2 text-danger"></i>
                <div><div class="text-muted small">Cerradas</div><div class="fs-4 fw-bold">${fn:length(sucursales) - abiertas}</div></div>
            </div>
        </div>
    </div>
</div>

<div class="card shadow-sm border-0">
    <div class="card-header bg-white d-flex flex-wrap justify-content-between align-items-center gap-2">
        <span class="fw-semibold"><i class="bi bi-table"></i> Listado de sucursales</span>
        <div class="input-group input-group-sm" style="max-width: 280px;">
            <span class="input-group-text"><i class="bi bi-search"></i></span>
            <input type="search" id="buscar" class="form-control" placeholder="Buscar sucursal, distrito, gerente...">
        </div>
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0" id="tablaSucursales">
            <thead class="table-bembos">
            <tr>
                <th>#</th>
                <th>Sucursal</th>
                <th>Región</th>
                <th>Provincia</th>
                <th>Distrito</th>
                <th>Dirección</th>
                <th>Registro</th>
                <th>Gerente</th>
                <th>DNI</th>
                <th class="text-center">Estado</th>
            </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${empty sucursales}">
                    <tr>
                        <td colspan="10" class="text-center text-muted py-5">
                            <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                            No hay sucursales registradas.
                        </td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="s" items="${sucursales}" varStatus="i">
                        <tr>
                            <td class="text-muted">${i.count}</td>
                            <td class="fw-semibold"><c:out value="${s.nombre}"/></td>
                            <td><c:out value="${s.region}"/></td>
                            <td><c:out value="${s.provincia}"/></td>
                            <td><c:out value="${s.distrito}"/></td>
                            <td><c:out value="${s.direccion}"/></td>
                            <td class="text-nowrap">${s.fechaRegistroTexto}</td>
                            <td><c:out value="${s.gerente}"/></td>
                            <td><c:out value="${s.dniGerente}"/></td>
                            <td class="text-center">
                                <span class="badge rounded-pill ${s.estado ? 'text-bg-success' : 'text-bg-danger'}">
                                    ${s.estadoTexto}
                                </span>
                            </td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>
</div>

<script>
    // Filtro rápido en la tabla (lado del cliente)
    document.getElementById('buscar').addEventListener('input', e => {
        const texto = e.target.value.toLowerCase();
        document.querySelectorAll('#tablaSucursales tbody tr').forEach(fila => {
            fila.style.display = fila.innerText.toLowerCase().includes(texto) ? '' : 'none';
        });
    });
</script>

<jsp:include page="../includes/footer.jsp"/>
