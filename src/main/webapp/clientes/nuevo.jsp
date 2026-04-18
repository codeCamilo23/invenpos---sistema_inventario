<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <title>${empty cliente.id || cliente.id == 0 ? 'Nuevo' : 'Editar'} Cliente</title>
    </head>
    <body>
        <div class="container mt-3">
            <div class="card">
                <div class="card-body">
                    <h3>${empty cliente.id || cliente.id == 0 ? 'Nuevo' : 'Editar'} Cliente</h3>
                    <hr/>
                    <c:if test="${not empty sessionScope.error}">
                        <div class="alert alert-danger">${sessionScope.error}</div>
                        <c:remove var="error" scope="session"/>
                    </c:if>
                    <form action="ClienteControlador?accion=registrar" method="post">
                        <input type="hidden" name="id" value="${cliente.id}"/>
                        <div class="mb-3">
                            <label class="form-label">Nombres</label>
                            <input type="text" name="nombre" class="form-control"
                                   value="${cliente.nombre}" required/>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Apellidos</label>
                            <input type="text" name="apellido" class="form-control"
                                   value="${cliente.apellido}" required/>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" name="email" class="form-control"
                                   value="${cliente.email}" required/>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Teléfono</label>
                            <input type="text" name="telefono" class="form-control"
                                   value="${cliente.telefono}"/>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Dirección</label>
                            <input type="text" name="direccion" class="form-control"
                                   value="${cliente.direccion}"/>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Ciudad</label>
                            <input type="text" name="ciudad" class="form-control"
                                   value="${cliente.ciudad}"/>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Estado</label>
                            <select name="estado" class="form-control">
                                <option value="activo"  ${cliente.estado == 'activo'  ? 'selected' : ''}>Activo</option>
                                <option value="inactivo" ${cliente.estado == 'inactivo' ? 'selected' : ''}>Inactivo</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <button type="submit" class="btn btn-primary btn-sm">
                                <i class="fa fa-save"></i> registrar
                            </button>
                            <a href="ClienteControlador?accion=listar" class="btn btn-secondary btn-sm">
                                <i class="fa fa-arrow-left"></i> Volver atrás
                            </a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </body>
</html>
