<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css"/>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>SistemaPos — Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f0f4f8;
            display: flex;
            min-height: 100vh;
        }

        /* ── SIDEBAR ── */
        .sidebar {
            width: 230px;
            min-height: 100vh;
            background: #1a3a6b;
            display: flex;
            flex-direction: column;
            position: fixed;
            top: 0; left: 0;
        }

        .sidebar-brand {
            background: #122d55;
            padding: 20px 18px;
            display: flex;
            align-items: center;
            gap: 10px;
            color: #fff;
            font-size: 1.1rem;
            font-weight: 700;
            letter-spacing: .3px;
            border-bottom: 1px solid rgba(255,255,255,.08);
        }

        .sidebar-brand .brand-icon {
            width: 36px; height: 36px;
            background: #2563eb;
            border-radius: 8px;
            display: flex; align-items: center; justify-content: center;
            font-size: .9rem;
        }

        .sidebar-brand small {
            display: block;
            font-size: .65rem;
            font-weight: 400;
            color: rgba(255,255,255,.5);
            margin-top: 1px;
        }

        .sidebar-section {
            padding: 18px 14px 6px;
            font-size: .65rem;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: rgba(255,255,255,.35);
            font-weight: 600;
        }

        .sidebar-menu { padding: 4px 10px; list-style: none; }
        .sidebar-menu li { margin-bottom: 2px; }

        .sidebar-menu a {
            display: flex;
            align-items: center;
            gap: 11px;
            padding: 10px 12px;
            border-radius: 8px;
            color: rgba(255,255,255,.75);
            text-decoration: none;
            font-size: .875rem;
            transition: all .2s;
        }

        .sidebar-menu a:hover { background: rgba(255,255,255,.1); color: #fff; }

        .sidebar-menu a.active { background: #2563eb; color: #fff; font-weight: 600; }

        .sidebar-menu a .icon {
            width: 28px; height: 28px;
            border-radius: 6px;
            display: flex; align-items: center; justify-content: center;
            font-size: .78rem;
            background: rgba(255,255,255,.08);
            flex-shrink: 0;
        }

        .sidebar-menu a.active .icon { background: rgba(255,255,255,.2); }

        .sidebar-footer {
            margin-top: auto;
            padding: 14px 12px;
            border-top: 1px solid rgba(255,255,255,.08);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .user-avatar {
            width: 34px; height: 34px;
            background: #2563eb;
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            color: #fff; font-weight: 700; font-size: .85rem;
            flex-shrink: 0;
        }

        .user-info .name { font-size: .82rem; color: #fff; font-weight: 600; }
        .user-info .role { font-size: .7rem; color: rgba(255,255,255,.45); }

        /* ── TOPBAR ── */
        .topbar {
            position: fixed;
            top: 0; left: 230px; right: 0;
            height: 58px;
            background: #fff;
            border-bottom: 1px solid #dde3ee;
            display: flex;
            align-items: center;
            padding: 0 24px;
            gap: 14px;
            z-index: 99;
            box-shadow: 0 1px 4px rgba(0,0,0,.06);
        }

        .topbar-title { font-size: 1rem; font-weight: 700; color: #1a3a6b; flex: 1; }

        .topbar-date { font-size: .78rem; color: #6b7280; }

        .topbar-btn {
            width: 36px; height: 36px;
            border-radius: 8px;
            background: #f0f4f8;
            border: 1px solid #dde3ee;
            display: flex; align-items: center; justify-content: center;
            color: #6b7280;
            text-decoration: none;
            font-size: .82rem;
            transition: all .2s;
        }

        .topbar-btn:hover { background: #2563eb; color: #fff; border-color: #2563eb; }

        /* ── MAIN ── */
        .main { margin-left: 230px; margin-top: 58px; flex: 1; padding: 28px 24px; }

        /* ── STAT CARDS ── */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 16px;
            margin-bottom: 26px;
        }

        .stat-card {
            background: #fff;
            border-radius: 12px;
            padding: 20px;
            border: 1px solid #dde3ee;
            display: flex;
            align-items: center;
            gap: 16px;
            box-shadow: 0 1px 3px rgba(0,0,0,.05);
            transition: box-shadow .2s, transform .2s;
        }

        .stat-card:hover { box-shadow: 0 4px 16px rgba(37,99,235,.1); transform: translateY(-2px); }

        .stat-icon {
            width: 48px; height: 48px;
            border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.1rem; flex-shrink: 0;
        }

        .icon-blue   { background: #eff6ff; color: #2563eb; }
        .icon-green  { background: #f0fdf4; color: #16a34a; }
        .icon-orange { background: #fff7ed; color: #ea580c; }
        .icon-purple { background: #faf5ff; color: #7c3aed; }

        .stat-info .value { font-size: 1.7rem; font-weight: 800; color: #1a3a6b; line-height: 1; }
        .stat-info .label { font-size: .78rem; color: #6b7280; margin-top: 3px; }

        /* ── SECTION CARD ── */
        .section-card {
            background: #fff;
            border-radius: 12px;
            border: 1px solid #dde3ee;
            box-shadow: 0 1px 3px rgba(0,0,0,.05);
            margin-bottom: 22px;
            overflow: hidden;
        }

        .section-head {
            display: flex; align-items: center; justify-content: space-between;
            padding: 16px 20px;
            border-bottom: 1px solid #eef0f6;
        }

        .section-head h6 {
            font-size: .9rem; font-weight: 700; color: #1a3a6b; margin: 0;
            display: flex; align-items: center; gap: 8px;
        }

        .section-head h6 i { color: #2563eb; }

        .btn-ver {
            font-size: .78rem; padding: 6px 14px; border-radius: 7px;
            background: #eff6ff; color: #2563eb; border: 1px solid #bfdbfe;
            text-decoration: none; font-weight: 600; transition: all .2s;
        }

        .btn-ver:hover { background: #2563eb; color: #fff; }

        /* ── TABLE ── */
        .data-table { width: 100%; border-collapse: collapse; }

        .data-table th {
            padding: 10px 18px; font-size: .7rem; text-transform: uppercase;
            letter-spacing: .8px; color: #6b7280; font-weight: 600;
            background: #f8fafd; border-bottom: 1px solid #eef0f6; text-align: left;
        }

        .data-table td {
            padding: 12px 18px; font-size: .855rem; color: #374151;
            border-bottom: 1px solid #f3f4f6; vertical-align: middle;
        }

        .data-table tr:last-child td { border-bottom: none; }
        .data-table tr:hover td { background: #f8fafd; }

        .badge-activo   { background: #dcfce7; color: #16a34a; padding: 3px 10px; border-radius: 20px; font-size: .7rem; font-weight: 700; }
        .badge-inactivo { background: #fee2e2; color: #dc2626; padding: 3px 10px; border-radius: 20px; font-size: .7rem; font-weight: 700; }

        .btn-accion {
            width: 29px; height: 29px; border-radius: 7px;
            display: inline-flex; align-items: center; justify-content: center;
            font-size: .75rem; text-decoration: none; margin-right: 3px; transition: all .2s;
        }

        .btn-edit { background: #eff6ff; color: #2563eb; }
        .btn-edit:hover { background: #2563eb; color: #fff; }
        .btn-del  { background: #fef2f2; color: #dc2626; }
        .btn-del:hover  { background: #dc2626; color: #fff; }

        /* ── ACCESO RÁPIDO ── */
        .quick-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(140px, 1fr));
            gap: 14px;
            padding: 16px;
        }

        .quick-card {
            background: #f8fafd;
            border: 1px solid #dde3ee;
            border-radius: 10px;
            padding: 18px 14px;
            text-align: center;
            text-decoration: none;
            color: #1a3a6b;
            font-weight: 600;
            font-size: .85rem;
            transition: all .2s;
        }

        .quick-card:hover {
            border-color: #2563eb;
            background: #eff6ff;
            color: #2563eb;
            transform: translateY(-2px);
        }

        .quick-card .q-icon { font-size: 1.5rem; margin-bottom: 8px; display: block; }

        .page-header { margin-bottom: 22px; }
        .page-header h4 { font-size: 1.15rem; font-weight: 700; color: #1a3a6b; margin-bottom: 2px; }
        .page-header p  { font-size: .8rem; color: #6b7280; margin: 0; }
    </style>
</head>
<body>

<!-- ═══ SIDEBAR ═══ -->
<aside class="sidebar">
    <div class="sidebar-brand">
        <div class="brand-icon"><i class="fa fa-bolt" style="color:#fff"></i></div>
        <div>
            SistemaPos
            <small>Panel de Control</small>
        </div>
    </div>

    <div class="sidebar-section">Principal</div>
    <ul class="sidebar-menu">
        <li>
            <a href="dashboard.jsp" class="active">
                <div class="icon"><i class="fa fa-house"></i></div>
                Dashboard
            </a>
        </li>
    </ul>

    <div class="sidebar-section">Módulos</div>
    <ul class="sidebar-menu">
        <li>
            <a href="ClienteControlador?accion=listar">
                <div class="icon"><i class="fa fa-users"></i></div>
                Clientes
            </a>
        </li>
        <li>
            <a href="ProveedorControlador?accion=listar">
                <div class="icon"><i class="fa fa-truck"></i></div>
                Proveedores
            </a>
        </li>
        <li>
            <a href="ProductoControlador?accion=listar">
                <div class="icon"><i class="fa fa-box"></i></div>
                Productos
            </a>
        </li>
    </ul>

    <div class="sidebar-section">Sistema</div>
    <ul class="sidebar-menu">
        <li>
            <a href="#">
                <div class="icon"><i class="fa fa-gear"></i></div>
                Configuración
            </a>
        </li>
        <li>
            <a href="#">
                <div class="icon"><i class="fa fa-right-from-bracket"></i></div>
                Cerrar sesión
            </a>
        </li>
    </ul>

    <div class="sidebar-footer">
        <div class="user-avatar">A</div>
        <div class="user-info">
            <div class="name">Administrador</div>
            <div class="role">Admin · Sistema</div>
        </div>
    </div>
</aside>

<!-- ═══ TOPBAR ═══ -->
<header class="topbar">
    <div class="topbar-title">
        <i class="fa fa-house" style="color:#2563eb;margin-right:8px;font-size:.9rem"></i>
        Dashboard
    </div>
    <div class="topbar-date">
        <i class="fa fa-calendar" style="margin-right:5px"></i>
        <jsp:useBean id="now" class="java.util.Date"/>
        <%= new java.text.SimpleDateFormat("dd/MM/yyyy").format(now) %>
    </div>
    <a href="#" class="topbar-btn" title="Notificaciones"><i class="fa fa-bell"></i></a>
    <a href="#" class="topbar-btn" title="Salir"><i class="fa fa-right-from-bracket"></i></a>
</header>

<!-- ═══ MAIN ═══ -->
<main class="main">

    <div class="page-header">
        <h4>Bienvenido al sistema</h4>
        <p>Resumen general de tus módulos</p>
    </div>

    <!-- STAT CARDS -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon icon-blue"><i class="fa fa-users"></i></div>
            <div class="stat-info">
                <div class="value">${not empty totalClientes ? totalClientes : '0'}</div>
                <div class="label">Clientes</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon icon-green"><i class="fa fa-truck"></i></div>
            <div class="stat-info">
                <div class="value">${not empty totalProveedores ? totalProveedores : '0'}</div>
                <div class="label">Proveedores</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon icon-orange"><i class="fa fa-box"></i></div>
            <div class="stat-info">
                <div class="value">${not empty totalProductos ? totalProductos : '0'}</div>
                <div class="label">Productos</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon icon-purple"><i class="fa fa-chart-line"></i></div>
            <div class="stat-info">
                <div class="value">$0</div>
                <div class="label">Ventas del mes</div>
            </div>
        </div>
    </div>

    <!-- ACCESO RÁPIDO -->
    <div class="section-card">
        <div class="section-head">
            <h6><i class="fa fa-bolt"></i> Acceso rápido</h6>
        </div>
        <div class="quick-grid">
            <a href="ClienteControlador?accion=nuevo" class="quick-card">
                <span class="q-icon">👤</span> Nuevo Cliente
            </a>
            <a href="ClienteControlador?accion=listar" class="quick-card">
                <span class="q-icon">👥</span> Ver Clientes
            </a>
            <a href="ProveedorControlador?accion=nuevo" class="quick-card">
                <span class="q-icon">🚚</span> Nuevo Proveedor
            </a>
            <a href="ProductoControlador?accion=nuevo" class="quick-card">
                <span class="q-icon">📦</span> Nuevo Producto
            </a>
        </div>
    </div>

    <!-- TABLA CLIENTES -->
    <div class="section-card">
        <div class="section-head">
            <h6><i class="fa fa-users"></i> Últimos clientes registrados</h6>
            <a href="ClienteControlador?accion=listar" class="btn-ver">
                Ver todos <i class="fa fa-arrow-right"></i>
            </a>
        </div>
        <table class="data-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Nombre</th>
                    <th>Email</th>
                    <th>Ciudad</th>
                    <th>Estado</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${clientes}" var="c" begin="0" end="4">
                    <tr>
                        <td style="color:#9ca3af;font-size:.78rem">${c.id}</td>
                        <td><strong>${c.nombre} ${c.apellido}</strong></td>
                        <td style="color:#6b7280">${c.email}</td>
                        <td>${c.ciudad}</td>
                        <td>
                            <span class="${c.estado == 'activo' ? 'badge-activo' : 'badge-inactivo'}">
                                ${c.estado}
                            </span>
                        </td>
                        <td>
                            <a href="ClienteControlador?accion=editar&id=${c.id}" class="btn-accion btn-edit">
                                <i class="fa fa-pencil"></i>
                            </a>
                            <a href="ClienteControlador?accion=eliminar&id=${c.id}"
                               class="btn-accion btn-del"
                               onclick="return confirm('¿Eliminar cliente ${c.nombre}?')">
                                <i class="fa fa-trash"></i>
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty clientes}">
                    <tr>
                        <td colspan="6" style="text-align:center;padding:30px;color:#9ca3af">
                            <i class="fa fa-inbox" style="font-size:1.4rem;display:block;margin-bottom:8px"></i>
                            No hay clientes registrados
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
