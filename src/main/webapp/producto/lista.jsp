<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Productos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #f0f4f8; display: flex; min-height: 100vh; }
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
        .topbar { position: fixed; top: 0; left: 230px; right: 0; height: 58px; background: #fff; border-bottom: 1px solid #dde3ee; display: flex; align-items: center; padding: 0 24px; gap: 14px; z-index: 99; box-shadow: 0 1px 4px rgba(0,0,0,.06); }
        .topbar-title { font-size: 1rem; font-weight: 700; color: #1a3a6b; flex: 1; }
        .topbar-btn { width: 36px; height: 36px; border-radius: 8px; background: #f0f4f8; border: 1px solid #dde3ee; display: flex; align-items: center; justify-content: center; color: #6b7280; text-decoration: none; font-size: .82rem; transition: all .2s; }
        .topbar-btn:hover { background: #2563eb; color: #fff; border-color: #2563eb; }
        .main { margin-left: 230px; margin-top: 58px; flex: 1; padding: 28px 24px; }
        .page-header { margin-bottom: 22px; }
        .page-header h4 { font-size: 1.15rem; font-weight: 700; color: #1a3a6b; margin-bottom: 2px; }
        .page-header p { font-size: .8rem; color: #6b7280; margin: 0; }
        .section-card { background: #fff; border-radius: 12px; border: 1px solid #dde3ee; box-shadow: 0 1px 3px rgba(0,0,0,.05); margin-bottom: 22px; overflow: hidden; }
        .section-head { display: flex; align-items: center; justify-content: space-between; padding: 16px 20px; border-bottom: 1px solid #eef0f6; gap: 10px; flex-wrap: wrap; }
        .section-head h6 { font-size: .9rem; font-weight: 700; color: #1a3a6b; margin: 0; display: flex; align-items: center; gap: 8px; }
        .section-head h6 i { color: #2563eb; }
        .btn-nuevo { display: inline-flex; align-items: center; gap: 7px; padding: 8px 16px; border-radius: 8px; background: #2563eb; color: #fff; font-size: .82rem; font-weight: 600; text-decoration: none; transition: opacity .2s; }
        .btn-nuevo:hover { opacity: .85; color: #fff; }
        .btn-inv { display: inline-flex; align-items: center; gap: 7px; padding: 8px 14px; border-radius: 8px; background: #f0fdf4; color: #16a34a; font-size: .82rem; font-weight: 600; text-decoration: none; border: 1px solid #bbf7d0; transition: all .2s; }
        .btn-inv:hover { background: #16a34a; color: #fff; }
        .btn-dash { display: inline-flex; align-items: center; gap: 7px; padding: 8px 14px; border-radius: 8px; background: #f0f4f8; color: #1a3a6b; font-size: .82rem; font-weight: 600; text-decoration: none; border: 1px solid #dde3ee; transition: all .2s; }
        .btn-dash:hover { background: #1a3a6b; color: #fff; }
        .data-table { width: 100%; border-collapse: collapse; }
        .data-table th { padding: 10px 16px; font-size: .7rem; text-transform: uppercase; letter-spacing: .8px; color: #6b7280; font-weight: 600; background: #f8fafd; border-bottom: 1px solid #eef0f6; text-align: left; }
        .data-table td { padding: 11px 16px; font-size: .845rem; color: #374151; border-bottom: 1px solid #f3f4f6; vertical-align: middle; }
        .data-table tr:last-child td { border-bottom: none; }
        .data-table tr:hover td { background: #f8fafd; }
        .badge-activo   { background: #dcfce7; color: #16a34a; padding: 3px 10px; border-radius: 20px; font-size: .7rem; font-weight: 700; }
        .badge-inactivo { background: #fee2e2; color: #dc2626; padding: 3px 10px; border-radius: 20px; font-size: .7rem; font-weight: 700; }
        .stock-ok   { color: #16a34a; font-weight: 700; }
        .stock-bajo { color: #ea580c; font-weight: 700; }
        .stock-cero { color: #dc2626; font-weight: 700; }
        .btn-accion { width: 29px; height: 29px; border-radius: 7px; display: inline-flex; align-items: center; justify-content: center; font-size: .75rem; text-decoration: none; margin-right: 3px; transition: all .2s; }
        .btn-edit { background: #eff6ff; color: #2563eb; }
        .btn-edit:hover { background: #2563eb; color: #fff; }
        .btn-del  { background: #fef2f2; color: #dc2626; }
        .btn-del:hover  { background: #dc2626; color: #fff; }
        .alerta-stock { background: #fff7ed; border: 1px solid #fed7aa; border-radius: 10px; padding: 14px 18px; margin-bottom: 20px; display: flex; align-items: center; gap: 10px; font-size: .85rem; color: #9a3412; }
    </style>
</head>
<body>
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
        <li><a href="ProveedorControlador?accion=listar"><div class="icon"><i class="fa fa-truck"></i></div>Proveedores</a></li>
        <li><a href="ProductoControlador?accion=listar" class="active"><div class="icon"><i class="fa fa-box"></i></div>Productos</a></li>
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

<header class="topbar">
    <div class="topbar-title"><i class="fa fa-box" style="color:#2563eb;margin-right:8px;font-size:.9rem"></i>Productos</div>
    <a href="dashboard.jsp" class="topbar-btn"><i class="fa fa-house"></i></a>
</header>

<main class="main">
    <div class="page-header">
        <h4>Gestión de Productos</h4>
        <p>Administra el catálogo de productos e inventario</p>
    </div>

    <!-- Alerta stock bajo -->
    <c:if test="${not empty stockBajo}">
        <div class="alerta-stock">
            <i class="fa fa-triangle-exclamation fa-lg"></i>
            <span><strong>${stockBajo.size()} producto(s)</strong> con stock igual o menor a 5 unidades. Revisa el inventario.</span>
            <a href="ProductoControlador?accion=inventario" style="margin-left:auto;color:#9a3412;font-weight:600;text-decoration:underline">Ver movimientos</a>
        </div>
    </c:if>

    <div class="section-card">
        <div class="section-head">
            <h6><i class="fa fa-box"></i> Lista de Productos</h6>
            <div style="display:flex;gap:8px;flex-wrap:wrap">
                <a href="ProductoControlador?accion=inventario" class="btn-inv">
                    <i class="fa fa-arrows-rotate"></i> Movimientos
                </a>
                <a href="ProductoControlador?accion=nuevo" class="btn-nuevo">
                    <i class="fa fa-plus"></i> Nuevo
                </a>
                <a href="dashboard.jsp" class="btn-dash">
                    <i class="fa fa-house"></i> Dashboard
                </a>
            </div>
        </div>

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
                    <th>Código</th>
                    <th>Nombre</th>
                    <th>Categoría</th>
                    <th>P. Compra</th>
                    <th>P. Venta</th>
                    <th>Stock</th>
                    <th>Proveedor</th>
                    <th>Estado</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${productos}" var="p">
                    <tr>
                        <td style="color:#6b7280;font-size:.78rem;font-weight:600">${p.codigo}</td>
                        <td><strong>${p.nombre}</strong><br/><small style="color:#9ca3af">${p.descripcion}</small></td>
                        <td>${p.categoria}</td>
                        <td>$<fmt:formatNumber value="${p.precio_compra}" pattern="#,##0.00"/></td>
                        <td style="color:#16a34a;font-weight:600">$<fmt:formatNumber value="${p.precio_venta}" pattern="#,##0.00"/></td>
                        <td>
                            <span class="${p.stock == 0 ? 'stock-cero' : p.stock <= 5 ? 'stock-bajo' : 'stock-ok'}">
                                ${p.stock}
                                <c:if test="${p.stock == 0}"> ⚠</c:if>
                                <c:if test="${p.stock > 0 && p.stock <= 5}"> ↓</c:if>
                            </span>
                        </td>
                        <td style="color:#6b7280">${empty p.nombreProveedor ? '—' : p.nombreProveedor}</td>
                        <td><span class="${p.estado == 'activo' ? 'badge-activo' : 'badge-inactivo'}">${p.estado}</span></td>
                        <td>
                            <a href="ProductoControlador?accion=editar&id=${p.id}" class="btn-accion btn-edit" title="Editar">
                                <i class="fa fa-pencil"></i>
                            </a>
                            <a href="ProductoControlador?accion=eliminar&id=${p.id}"
                               class="btn-accion btn-del" title="Eliminar"
                               onclick="return confirm('¿Eliminar producto ${p.nombre}?')">
                                <i class="fa fa-trash"></i>
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty productos}">
                    <tr>
                        <td colspan="9" style="text-align:center;padding:30px;color:#9ca3af">
                            <i class="fa fa-box-open" style="font-size:1.4rem;display:block;margin-bottom:8px"></i>
                            No hay productos registrados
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
