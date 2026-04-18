<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>${empty producto.id || producto.id == 0 ? 'Nuevo' : 'Editar'} Producto</title>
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
        .form-card { background: #fff; border-radius: 12px; border: 1px solid #dde3ee; box-shadow: 0 1px 3px rgba(0,0,0,.05); overflow: hidden; max-width: 720px; }
        .form-head { padding: 18px 24px; border-bottom: 1px solid #eef0f6; }
        .form-head h5 { font-size: .95rem; font-weight: 700; color: #1a3a6b; margin: 0; display: flex; align-items: center; gap: 8px; }
        .form-head h5 i { color: #2563eb; }
        .form-body { padding: 24px; }
        .form-label { font-size: .82rem; font-weight: 600; color: #374151; margin-bottom: 5px; }
        .form-control, .form-select { font-size: .875rem; border-radius: 8px; border: 1px solid #dde3ee; padding: 9px 12px; font-family: 'Segoe UI', sans-serif; }
        .form-control:focus, .form-select:focus { border-color: #2563eb; box-shadow: 0 0 0 3px rgba(37,99,235,.1); }
        .btn-guardar { display: inline-flex; align-items: center; gap: 7px; padding: 9px 20px; border-radius: 8px; background: #2563eb; color: #fff; font-size: .875rem; font-weight: 600; border: none; cursor: pointer; transition: opacity .2s; }
        .btn-guardar:hover { opacity: .85; }
        .btn-volver { display: inline-flex; align-items: center; gap: 7px; padding: 9px 16px; border-radius: 8px; background: #f0f4f8; color: #374151; font-size: .875rem; font-weight: 600; text-decoration: none; border: 1px solid #dde3ee; transition: all .2s; }
        .btn-volver:hover { background: #1a3a6b; color: #fff; }
        .section-divider { font-size: .75rem; font-weight: 700; color: #2563eb; text-transform: uppercase; letter-spacing: 1px; margin: 20px 0 14px; padding-bottom: 6px; border-bottom: 1px solid #eef0f6; }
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
    <div class="topbar-title">
        <i class="fa fa-box" style="color:#2563eb;margin-right:8px;font-size:.9rem"></i>
        ${empty producto.id || producto.id == 0 ? 'Nuevo' : 'Editar'} Producto
    </div>
    <a href="dashboard.jsp" class="topbar-btn"><i class="fa fa-house"></i></a>
</header>

<main class="main">
    <div class="form-card">
        <div class="form-head">
            <h5><i class="fa fa-box"></i> ${empty producto.id || producto.id == 0 ? 'Registrar nuevo' : 'Editar'} producto</h5>
        </div>
        <div class="form-body">

            <c:if test="${not empty sessionScope.error}">
                <div class="alert alert-danger">${sessionScope.error}</div>
                <c:remove var="error" scope="session"/>
            </c:if>

            <form action="ProductoControlador?accion=registrar" method="post">
                <input type="hidden" name="id" value="${producto.id}"/>

                <div class="section-divider">Información general</div>
                <div class="row">
                    <div class="col-md-4 mb-3">
                        <label class="form-label">Código</label>
                        <input type="text" name="codigo" class="form-control"
                               value="${producto.codigo}" required placeholder="Ej: PROD-001"/>
                    </div>
                    <div class="col-md-8 mb-3">
                        <label class="form-label">Nombre del Producto</label>
                        <input type="text" name="nombre" class="form-control"
                               value="${producto.nombre}" required placeholder="Nombre del producto"/>
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label">Descripción</label>
                    <textarea name="descripcion" class="form-control" rows="2"
                              placeholder="Descripción breve del producto">${producto.descripcion}</textarea>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Categoría</label>
                        <input type="text" name="categoria" class="form-control"
                               value="${producto.categoria}" placeholder="Ej: Electrónica, Ropa..."/>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Proveedor</label>
                        <select name="proveedor_id" class="form-select">
                            <option value="">-- Sin proveedor --</option>
                            <c:forEach items="${proveedores}" var="prov">
                                <option value="${prov.id}" ${producto.proveedor_id == prov.id ? 'selected' : ''}>
                                    ${prov.proveedor} (${prov.nit})
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                </div>

                <div class="section-divider">Precios e inventario</div>
                <div class="row">
                    <div class="col-md-4 mb-3">
                        <label class="form-label">Precio Compra</label>
                        <input type="number" step="0.01" min="0" name="precio_compra" class="form-control"
                               value="${producto.precio_compra}" required placeholder="0.00"/>
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label">Precio Venta</label>
                        <input type="number" step="0.01" min="0" name="precio_venta" class="form-control"
                               value="${producto.precio_venta}" required placeholder="0.00"/>
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label">Stock inicial</label>
                        <input type="number" min="0" name="stock" class="form-control"
                               value="${producto.stock}" required placeholder="0"/>
                    </div>
                </div>

                <div class="mb-4">
                    <label class="form-label">Estado</label>
                    <select name="estado" class="form-select">
                        <option value="activo"   ${producto.estado == 'activo'   ? 'selected' : ''}>Activo</option>
                        <option value="inactivo" ${producto.estado == 'inactivo' ? 'selected' : ''}>Inactivo</option>
                    </select>
                </div>

                <div style="display:flex;gap:10px">
                    <button type="submit" class="btn-guardar">
                        <i class="fa fa-save"></i>
                        ${empty producto.id || producto.id == 0 ? 'Registrar' : 'Actualizar'}
                    </button>
                    <a href="ProductoControlador?accion=listar" class="btn-volver">
                        <i class="fa fa-arrow-left"></i> Volver
                    </a>
                    <a href="dashboard.jsp" class="btn-volver">
                        <i class="fa fa-house"></i> Dashboard
                    </a>
                </div>
            </form>
        </div>
    </div>
</main>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
