<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Bembos | Gestión de Sucursales</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/estilos.css" rel="stylesheet">
</head>
<body class="bg-light d-flex flex-column min-vh-100">

<nav class="navbar navbar-expand-lg navbar-dark navbar-bembos shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold d-flex align-items-center gap-2"
           href="${pageContext.request.contextPath}/sucursales">
            <span class="logo-bembos">B</span> Bembos <small class="fw-light opacity-75">| Sucursales</small>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#menu">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="menu">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link ${param.menu == 'listar' ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/sucursales">
                        <i class="bi bi-list-ul"></i> Listado
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${param.menu == 'nuevo' ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/sucursales?accion=nuevo">
                        <i class="bi bi-plus-circle"></i> Nueva sucursal
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<main class="container my-4 flex-grow-1">
