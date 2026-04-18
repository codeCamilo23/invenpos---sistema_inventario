<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Proveedores</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #f0f4f8; display: flex; min-height: 100vh; }

        /* ── SIDEBAR ── */
        .sidebar { width: 230px; min-height: 100vh; background: #1a3a6b; display: flex; flex-direction: column; position: fixed; top: 0; left: 0; }
        .sidebar-brand { background: #122d55; padding: 20px 18px; display: flex; align-items: center; gap: 10px; color: #fff; font-size: 1.1rem; font-weight: 700; border-bottom: 1px solid rgba(255,255,255,.08); text-decoration: none; }
        .sidebar-brand .brand-icon { width: 36px; height: 36px; background: #2563eb; border-radius: 8px; display: flex; align-items: center; justify-content: center; }
        .sidebar-brand small { display: block; font-size: .65rem; font-weight: 400; color: rgba(255,255,255,.5); margin-top: 1px; }
        .sidebar-section { padding: 18px 14px 6px; font-size: .65rem; text-transform: uppercase; letter-spacing: 1.5px; color: rgba(255,255,255,.35); font-weight: 600; }
        .sidebar-menu { padding: 4px 10px; list-style: none; }
        .sidebar-menu li { margin-bottom: 2px; }
        .sidebar-menu a { display: flex; align-items: center; gap: 11px; padding: 10px 12px; border-radius: 8px; color: rgba(255,255,255,.75); text-decoration: none; font-size: .875rem; transition: all .2s; }
        .sidebar-menu a:hover { background: rgba(255,255,255,.1); color: #fff; }
        .sidebar-menu a.active { background: #2563eb; color: #fff; font-weight: 600; }
        .sidebar-menu a .icon { width: 28px; height: 28px; border-radius: 6px; display: flex; align-items: center; justify-content: center; font-size: .78rem; background: rgba(255,255,255,.08); flex-shrink: 0; }
        .sidebar-menu a.active .icon { background: rgba(255,255,255,.2); }
        .sidebar-footer { margin-top: auto; padding: 14px 12px; border-top: 1px solid rgba(255,255,255,.08); display: flex; align-items: center; gap: 10px; }
        .user-avatar { width: 34px; height: 34px; background: #2563eb; border-radius: 50%; display: flex; align-items: center; justify-content: center; color: #fff; font-weight: 700; font-size: .85rem; flex-shrink: 0; }
        .user-info .name { font-size: .82rem; color: #fff; font-weight: 600; }
        .user-info .role { font-size: .7rem; color: rgba(255,255,255,.45); }

        /* ── TOPBAR ── */
        .topbar { position: fixed; top: 0; left: 230px; right: 0; height: 58px; background: #fff; border-bottom: 1px solid #dde3ee; display: flex; align-items: center; padding: 0 24px; gap: 14px; z-index: 99; box-shadow: 0 1px 4px rgba(0,0,0,.06); }
        .topbar-title { font-size: 1rem; font-weight: 700; color: #1a3a6b; flex: 1; }
        .topbar-btn { width: 36px; height: 36px; border-radius: 8px; background: #f0f4f8; border: 1px solid #dde3ee; display: flex; align-items: center; justify-content: center; color: #6b7280; text-decoration: none; font-size: .82rem; transition: all .2s; }
        .topbar-btn:hover { background: #2563eb; color: #fff; border-color: #2563eb; }

        /* ── MAIN ── */
        .main { margin-left: 230px; margin-top: 58px; flex: 1; padding: 28px 24px; }

        .page-header { margin-bottom: 22px; }
        .page-header h4 { font-size: 1.15rem; font-weight: 700; color: #1a3a6b; margin-bottom: 2px; }
        .page-header p  { font-size: .8rem; color: #6b7280; margin: 0; }

        .section-card { background: #fff; border-radius: 12px; border: 1px solid #dde3ee; box-shadow: 0 1px 3px rgba(0,0,0,.05); overflow: hidden; }
        .section-head { display: flex; align-items: center; justify-content: space-between; padding: 16px 20px; border-bottom: 1px solid #eef0f6; gap: 12px; flex-wrap: wrap; }
        .section-head h6 { font-size: .9rem; font-weight: 700; color: #1a3a6b; margin: 0; display: flex; align-items: center; gap: 8px; }
        .section-head h6 i { color: #2563eb; }

        .btn-nuevo { display: inline-flex; align-items: center; gap: 7px; padding: 8px 16px; border-radius: 8px; background: #2563eb; color: #fff; font-size: .82rem; font-weight: 600; text-decoration: none; transition: opacity .2s; }
        .btn-nuevo:hover { opacity: .85; color: #fff; }

        .btn-dash { display: inline-flex; align-items: center; gap: 7px; padding: 8px 14px; border-radius: 8px; background: #f0f4f8; color: #1a3a6b; font-size: .82rem; font-weight: 600; text-decoration: none; border: 1px solid #dde3ee; transition: all .2s; }
        .btn-dash:hover { background: #1a3a6b; color: #fff; }

        /* Buscador por NIT */
        .search-box { display: flex; gap: 8px; align-items: center; }
        .search-box input { padding: 7px 12px; border-radius: 8px; border: 1px solid #dde3ee; font-size: .82rem; outline: none; font-family: 'Segoe UI', sans-serif; }
        .search-box input:focus { border-color: #2563eb; }
        .btn-buscar { padding: 7px 14px; border-radius: 8px; background: #eff6ff; color: #2563eb; border: 1px solid #bfdbfe; font-size: .82rem; font-weight: 600; text-decoration: none; transition: all .2s; cursor: pointer; }
        .btn-buscar:hover { background: #2563eb; color: #fff; }

        .data-table { width: 100%; border-collapse: collapse; }
        .data-table th { padding: 10px 18px; font-size: .7rem; text-transform: uppercase; letter-spacing: .8px; color: #6b7280; font-weight: 600; background: #f8fafd; border-bottom: 1px solid #eef0f6; text-align: left; }
        .data-table td { padding: 12px 18px; font-size: .855rem; color: #374151; border-bottom: 1px solid #f3f4f6; vertical-align: middle; }
        .data-table tr:last-child td { border-bottom: none; }
        .data-table tr:hover td { background: #f8fafd; }

        .btn-accion { width: 29px; height: 29px; border-radius: 7px; display: inline-flex; align-items: center; justify-content: center; font-size: .75rem; text-decoration: none; margin-right: 3px; transition: all .2s; }
        .btn-edit { background: #eff6ff; color: #2563eb; }
        .btn-edit:hover { background: #2563eb; color: #fff; }
        .btn-del  { background: #fef2f2; color: #dc2626; }
        .btn-del:hover  { background: #dc2626; color: #fff; }
    </style>
</head>
<body>

<!-- SIDEBAR -->
<aside class="sidebar">
    <a href="dashboard.jsp" class="sidebar-brand">
        <div class="brand-icon"><i class="fa fa-bolt" style="color:#fff"></i></div>
        <div>SistemaPos <small>Panel de Control</small></div>
    </a>
    <div class="sidebar-section">Principal</div>
    <ul class="sidebar-menu">
        <li><a href="dashboard.jsp"><div class="icon"><i class="fa fa-house"></i></div>Dashboard</a></li>
    </ul>
    <div class="sidebar-section">Módulos</div>
    <ul class="sidebar-menu">
        <li><a href="ClienteControlador?accion=listar"><div class="icon"><i class="fa fa-users"></i></div>Clientes</a></li>
        <li><a href="ProveedorControlador?accion=listar" class="active"><div class="icon"><i class="fa fa-truck"></i></div>Proveedores</a></li>
        <li><a href="ProductoControlador?accion=listar"><div class="icon"><i class="fa fa-box"></i></div>Productos</a></li>
    </ul>
    <div class="sidebar-section">Sistema</div>
    <ul class="sidebar-menu">
        <li><a href="#"><div class="icon"><i class="fa fa-gear"></i></div>Configuración</a></li>
        <li><a href="#"><div class="icon"><i class="fa fa-right-from-bracket"></i></div>Cerrar sesión</a></li>
    </ul>
    <div class="sidebar-footer">
        <div class="user-avatar">A</div>
        <div class="user-info"><div class="name">Administrador</div><div class="role">Admin · Sistema</div></div>
    </div>
</aside>

<!-- TOPBAR -->
<header class="topbar">
    <div class="topbar-title"><i class="fa fa-truck" style="color:#2563eb;margin-right:8px;font-size:.9rem"></i>Proveedores</div>
    <a href="dashboard.jsp" class="topbar-btn" title="Dashboard"><i class="fa fa-house"></i></a>
</header>

<!-- MAIN -->
<main class="main">
    <div class="page-header">
        <h4>Gestión de Proveedores</h4>
        <p>Administra los proveedores del sistema</p>
    </div>

    <div class="section-card">
        <div class="section-head">
            <h6><i class="fa fa-truck"></i> Lista de Proveedores</h6>
            <div style="display:flex;gap:8px;align-items:center;flex-wrap:wrap">
                <!-- Búsqueda por NIT -->
                <form action="ProveedorControlador" method="get" class="search-box">
                    <input type="hidden" name="accion" value="buscar"/>
                    <input type="text" name="nit" placeholder="Buscar por NIT..."/>
                    <button type="submit" class="btn-buscar"><i class="fa fa-search"></i></button>
                </form>
                <a href="ProveedorControlador?accion=nuevo" class="btn-nuevo">
                    <i class="fa fa-plus"></i> Nuevo
                </a>
                <a href="dashboard.jsp" class="btn-dash">
                    <i class="fa fa-house"></i> Dashboard
                </a>
            </div>
        </div>

        <!-- Mensajes -->
        <c:if test="${not empty sessionScope.success}">
            <div class="alert alert-success m-3">${sessionScope.success}</div>
            <c:remove var="success" scope="session"/>
        </c:if>
        <c:if test="${not empty sessionScope.error}">
            <div class="alert alert-danger m-3">${sessionScope.error}</div>
            <c:remove var="error" scope="session"/>
        </c:if>

        <table class="data-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Proveedor</th>
                    <th>NIT</th>
                    <th>Teléfono</th>
                    <th>Email</th>
                    <th>Dirección</th>
                    <th>Ciudad</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${proveedores}" var="p">
                    <tr>
                        <td style="color:#9ca3af;font-size:.78rem">${p.id}</td>
                        <td><strong>${p.proveedor}</strong></td>
                        <td style="color:#6b7280">${p.nit}</td>
                        <td>${p.telefono}</td>
                        <td style="color:#6b7280">${p.email}</td>
                        <td>${p.direccion}</td>
                        <td>${p.ciudad}</td>
                        <td>
                            <a href="ProveedorControlador?accion=editar&id=${p.id}" class="btn-accion btn-edit">
                                <i class="fa fa-pencil"></i>
                            </a>
                            <a href="ProveedorControlador?accion=eliminar&id=${p.id}"
                               class="btn-accion btn-del"
                               onclick="return confirm('¿Eliminar proveedor ${p.proveedor}?')">
                                <i class="fa fa-trash"></i>
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty proveedores}">
                    <tr>
                        <td colspan="8" style="text-align:center;padding:30px;color:#9ca3af">
                            <i class="fa fa-inbox" style="font-size:1.4rem;display:block;margin-bottom:8px"></i>
                            No hay proveedores registrados
                        </td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
