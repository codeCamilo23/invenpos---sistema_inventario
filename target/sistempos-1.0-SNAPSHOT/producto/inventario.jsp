<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Movimientos de Inventario</title>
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

        /* Layout 2 columnas */
        .grid-2 { display: grid; grid-template-columns: 380px 1fr; gap: 20px; align-items: start; }

        .section-card { background: #fff; border-radius: 12px; border: 1px solid #dde3ee; box-shadow: 0 1px 3px rgba(0,0,0,.05); overflow: hidden; }
        .section-head { display: flex; align-items: center; justify-content: space-between; padding: 16px 20px; border-bottom: 1px solid #eef0f6; }
        .section-head h6 { font-size: .9rem; font-weight: 700; color: #1a3a6b; margin: 0; display: flex; align-items: center; gap: 8px; }
        .section-head h6 i { color: #2563eb; }

        /* Formulario de movimiento */
        .mov-form { padding: 20px; }
        .form-label { font-size: .82rem; font-weight: 600; color: #374151; margin-bottom: 5px; }
        .form-control, .form-select { font-size: .875rem; border-radius: 8px; border: 1px solid #dde3ee; padding: 9px 12px; font-family: 'Segoe UI', sans-serif; width: 100%; }
        .form-control:focus, .form-select:focus { border-color: #2563eb; box-shadow: 0 0 0 3px rgba(37,99,235,.1); outline: none; }
        .mb-3 { margin-bottom: 14px; }

        .tipo-btns { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; margin-bottom: 14px; }
        .tipo-btn { padding: 10px; border-radius: 8px; border: 2px solid #dde3ee; background: #f8fafd; cursor: pointer; text-align: center; font-size: .85rem; font-weight: 600; transition: all .2s; }
        .tipo-btn.entrada-btn:hover, .tipo-btn.entrada-btn.selected { background: #f0fdf4; border-color: #16a34a; color: #16a34a; }
        .tipo-btn.salida-btn:hover,  .tipo-btn.salida-btn.selected  { background: #fef2f2; border-color: #dc2626; color: #dc2626; }

        .btn-registrar { width: 100%; padding: 10px; border-radius: 8px; background: #2563eb; color: #fff; font-size: .9rem; font-weight: 700; border: none; cursor: pointer; transition: opacity .2s; }
        .btn-registrar:hover { opacity: .85; }

        /* Tabla movimientos */
        .data-table { width: 100%; border-collapse: collapse; }
        .data-table th { padding: 10px 16px; font-size: .7rem; text-transform: uppercase; letter-spacing: .8px; color: #6b7280; font-weight: 600; background: #f8fafd; border-bottom: 1px solid #eef0f6; text-align: left; }
        .data-table td { padding: 11px 16px; font-size: .845rem; color: #374151; border-bottom: 1px solid #f3f4f6; vertical-align: middle; }
        .data-table tr:last-child td { border-bottom: none; }
        .data-table tr:hover td { background: #f8fafd; }

        .badge-entrada { background: #dcfce7; color: #16a34a; padding: 3px 10px; border-radius: 20px; font-size: .7rem; font-weight: 700; }
        .badge-salida  { background: #fee2e2; color: #dc2626; padding: 3px 10px; border-radius: 20px; font-size: .7rem; font-weight: 700; }

        .btn-filtro { display: inline-flex; align-items: center; gap: 6px; padding: 6px 12px; border-radius: 7px; background: #eff6ff; color: #2563eb; border: 1px solid #bfdbfe; font-size: .78rem; font-weight: 600; text-decoration: none; transition: all .2s; }
        .btn-filtro:hover { background: #2563eb; color: #fff; }
        .btn-todos  { display: inline-flex; align-items: center; gap: 6px; padding: 6px 12px; border-radius: 7px; background: #f0f4f8; color: #374151; border: 1px solid #dde3ee; font-size: .78rem; font-weight: 600; text-decoration: none; transition: all .2s; }
        .btn-todos:hover { background: #1a3a6b; color: #fff; }

        @media(max-width: 900px) { .grid-2 { grid-template-columns: 1fr; } }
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
    <div class="topbar-title"><i class="fa fa-arrows-rotate" style="color:#2563eb;margin-right:8px;font-size:.9rem"></i>Movimientos de Inventario</div>
    <a href="ProductoControlador?accion=listar" class="topbar-btn" title="Productos"><i class="fa fa-box"></i></a>
    <a href="dashboard.jsp" class="topbar-btn" title="Dashboard"><i class="fa fa-house"></i></a>
</header>

<main class="main">
    <div class="page-header">
        <h4>Control de Inventario</h4>
        <p>Registra entradas y salidas de productos</p>
    </div>

    <c:if test="${not empty sessionScope.success}">
        <div class="alert alert-success">${sessionScope.success}</div>
        <c:remove var="success" scope="session"/>
    </c:if>
    <c:if test="${not empty sessionScope.error}">
        <div class="alert alert-danger">${sessionScope.error}</div>
        <c:remove var="error" scope="session"/>
    </c:if>

    <div class="grid-2">

        <!-- ── FORMULARIO NUEVO MOVIMIENTO ── -->
        <div class="section-card">
            <div class="section-head">
                <h6><i class="fa fa-plus-circle"></i> Nuevo Movimiento</h6>
            </div>
            <div class="mov-form">
                <form action="ProductoControlador?accion=movimiento" method="post">

                    <div class="mb-3">
                        <label class="form-label">Producto</label>
                        <select name="producto_id" class="form-select" required>
                            <option value="">-- Selecciona un producto --</option>
                            <c:forEach items="${productos}" var="p">
                                <option value="${p.id}"
                                    ${not empty productoFiltro && productoFiltro.id == p.id ? 'selected' : ''}>
                                    ${p.nombre} — Stock: ${p.stock}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Tipo de movimiento</label>
                        <div class="tipo-btns">
                            <label class="tipo-btn entrada-btn">
                                <input type="radio" name="tipo" value="entrada" style="display:none" required/>
                                <i class="fa fa-arrow-down"></i> Entrada
                            </label>
                            <label class="tipo-btn salida-btn">
                                <input type="radio" name="tipo" value="salida" style="display:none"/>
                                <i class="fa fa-arrow-up"></i> Salida
                            </label>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Cantidad</label>
                        <input type="number" name="cantidad" class="form-control" min="1" required placeholder="0"/>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Descripción / Motivo</label>
                        <input type="text" name="descripcion" class="form-control" placeholder="Ej: Compra a proveedor, Venta, Ajuste..."/>
                    </div>

                    <button type="submit" class="btn-registrar">
                        <i class="fa fa-save"></i> Registrar Movimiento
                    </button>
                </form>
            </div>
        </div>

        <!-- ── TABLA MOVIMIENTOS ── -->
        <div class="section-card">
            <div class="section-head">
                <h6><i class="fa fa-list"></i>
                    <c:choose>
                        <c:when test="${not empty productoFiltro}">
                            Movimientos: ${productoFiltro.nombre}
                        </c:when>
                        <c:otherwise>Todos los movimientos</c:otherwise>
                    </c:choose>
                </h6>
                <c:if test="${not empty productoFiltro}">
                    <a href="ProductoControlador?accion=inventario" class="btn-todos">
                        <i class="fa fa-list"></i> Ver todos
                    </a>
                </c:if>
            </div>
            <table class="data-table">
                <thead>
                    <tr>
                        <th>Producto</th>
                        <th>Tipo</th>
                        <th>Cantidad</th>
                        <th>Descripción</th>
                        <th>Fecha</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${movimientos}" var="m">
                        <tr>
                            <td><strong>${m.nombreProducto}</strong></td>
                            <td><span class="${m.tipo == 'entrada' ? 'badge-entrada' : 'badge-salida'}">${m.tipo}</span></td>
                            <td style="font-weight:700;color:${m.tipo == 'entrada' ? '#16a34a' : '#dc2626'}">
                                ${m.tipo == 'entrada' ? '+' : '-'}${m.cantidad}
                            </td>
                            <td style="color:#6b7280">${empty m.descripcion ? '—' : m.descripcion}</td>
                            <td style="color:#6b7280;font-size:.78rem">${m.fecha}</td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty movimientos}">
                        <tr>
                            <td colspan="5" style="text-align:center;padding:30px;color:#9ca3af">
                                <i class="fa fa-inbox" style="font-size:1.4rem;display:block;margin-bottom:8px"></i>
                                No hay movimientos registrados
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>

    </div>
</main>

<script>
    // Resaltar botón de tipo seleccionado
    document.querySelectorAll('.tipo-btn').forEach(btn => {
        btn.addEventListener('click', function() {
            document.querySelectorAll('.tipo-btn').forEach(b => b.classList.remove('selected'));
            this.classList.add('selected');
        });
    });
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
