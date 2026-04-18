
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <title>Clientes registrados</title>
    </head>
    <body>
        <div class="container mt-3">
            <div class="card">
                <div class="card-body">
                    <h3>Gestión de Clientes</h3>


                    <%-- Mensajes de éxito/error --%>
                    <c:if test="${not empty sessionScope.success}">
                        <div class="alert alert-success">${sessionScope.success}</div>
                        <c:remove var="success" scope="session"/>
                    </c:if>
                    <c:if test="${not empty sessionScope.error}">
                        <div class="alert alert-danger">${sessionScope.error}</div>
                        <c:remove var="error" scope="session"/>
                    </c:if>

                    <a href="ClienteControlador?accion=nuevo" class="btn btn-success btn-sm mb-2">
                        <i class="fa fa-plus-circle"></i> Nuevo  <%-- fa-plus-circle corregido --%>
                    </a>
                    <a href="dashboard.jsp" class="btn btn-success btn-sm mb-2">
                        <i class="fa-solid fa-arrow-left"></i> volver atras  <%-- fa-plus-circle corregido --%>
                    </a>
                    <jsp:include page="../componentes/Mensaje.jsp" />
                    <table class="table table-bordered table-hover">
                        <thead class="table-dark">
                            <tr>
                                <th>ID</th>
                                <th>Nombres</th>
                                <th>Apellidos</th>
                                <th>correo electronico</th>
                                <th>direccion</th>
                                <th>telefono</th> 
                                <th>ciudad</th>
                                <th>Fecha Registro</th>
                                <th>estado</th>
                                <th>accion<th>

                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${clientes}" var="item">
                                <tr>
                                    <td>${item.id}</td>
                                    <td>${item.nombre}</td>
                                    <td>${item.apellido}</td>
                                    <td>${item.email}</td>
                                    <td>${item.direccion}</td>
                                    <td>${item.telefono }</td>
                                    <td>${item.ciudad}</td>
                                    <td>${item.fecha_registro}</td>
                                    <td>${item.estado}</td>
                                    <td>

                                        <a href="ClienteControlador?accion=editar&id=${item.id}"
                                           class="btn btn-primary btn-sm">
                                            <i class="fa fa-pencil"></i> Editar
                                        </a>
                                        <a href="ClienteControlador?accion=eliminar&id=${item.id}"
                                           class="btn btn-danger btn-sm"
                                           onclick="return confirm('¿Eliminar empleado ${item.nombre}?')">
                                            <i class="fa fa-trash"></i> Eliminar
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty clientes}">
                                <tr>
                                    <td colspan="10" class="text-center">No hay registros</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </body>
</html>
