<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%-- Importamos las etiquetas JSTL core (c:forEach, c:if, c:out) --%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agenda de Contactos</title>

    <%-- Bootstrap 5 para que se vea bonito sin escribir CSS a mano --%>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container my-5">

    <h1 class="text-center mb-4">📒 Agenda de Contactos</h1>

    <%-- ══════════════════════════════════════════════════
         SECCIÓN 1: FORMULARIO DE REGISTRO
         action="contacto" apunta al ContactoServlet
         method="post" llama al doPost del Servlet
    ══════════════════════════════════════════════════ --%>
    <div class="card shadow mb-5">
        <div class="card-header bg-primary text-white">
            <h5 class="mb-0">Registrar nuevo contacto</h5>
        </div>
        <div class="card-body">
            <form action="contacto" method="post">

                <div class="row g-3">

                    <%-- name="nombre" debe coincidir exactamente con request.getParameter("nombre") en el Servlet --%>
                    <div class="col-md-6">
                        <label for="nombre" class="form-label">Nombre(s) <span class="text-danger">*</span></label>
                        <input type="text" class="form-control" id="nombre" name="nombre"
                               placeholder="Ej. Juan Carlos" required>
                    </div>

                    <div class="col-md-6">
                        <label for="apellidos" class="form-label">Apellidos <span class="text-danger">*</span></label>
                        <input type="text" class="form-control" id="apellidos" name="apellidos"
                               placeholder="Ej. García López" required>
                    </div>

                    <div class="col-md-6">
                        <label for="telefono" class="form-label">Teléfono <span class="text-danger">*</span></label>
                        <input type="tel" class="form-control" id="telefono" name="telefono"
                               placeholder="Ej. 7771234567" required>
                    </div>

                    <div class="col-md-6">
                        <label for="telefonoAlt" class="form-label">Teléfono alternativo</label>
                        <input type="tel" class="form-control" id="telefonoAlt" name="telefonoAlt"
                               placeholder="Ej. 7779876543">
                    </div>

                    <div class="col-md-6">
                        <label for="correo" class="form-label">Correo electrónico</label>
                        <input type="email" class="form-control" id="correo" name="correo"
                               placeholder="Ej. contacto@email.com">
                    </div>

                    <div class="col-md-6">
                        <label for="redSocial" class="form-label">Red social</label>
                        <input type="text" class="form-control" id="redSocial" name="redSocial"
                               placeholder="Ej. @usuario_instagram">
                    </div>

                </div>

                <div class="mt-4">
                    <button type="submit" class="btn btn-primary">
                        💾 Registrar Contacto
                    </button>
                    <button type="reset" class="btn btn-secondary ms-2">
                        🗑️ Limpiar
                    </button>
                </div>

            </form>
        </div>
    </div>

    <%-- ══════════════════════════════════════════════════
         SECCIÓN 2: TABLA DE CONTACTOS
         listaContactos viene del Servlet via request.setAttribute(...)
         c:forEach recorre la lista igual que un for-each en Java
    ══════════════════════════════════════════════════ --%>
    <div class="card shadow">
        <div class="card-header bg-success text-white">
            <h5 class="mb-0">📋 Contactos registrados</h5>
        </div>
        <div class="card-body p-0">

            <%-- c:choose es como un if-else en JSTL --%>
            <c:choose>
                <%-- Si la lista está vacía, mostramos un mensaje amigable --%>
                <c:when test="${empty listaContactos}">
                    <p class="text-center text-muted p-4">
                        No hay contactos registrados aún. ¡Usa el formulario de arriba para agregar el primero!
                    </p>
                </c:when>

                <%-- Si hay contactos, los mostramos en una tabla --%>
                <c:otherwise>
                    <div class="table-responsive">
                        <table class="table table-striped table-hover mb-0">
                            <thead class="table-dark">
                                <tr>
                                    <th>#</th>
                                    <th>Nombre(s)</th>
                                    <th>Apellidos</th>
                                    <th>Teléfono</th>
                                    <th>Tel. Alternativo</th>
                                    <th>Correo</th>
                                    <th>Red Social</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%-- c:forEach recorre cada objeto Contacto de la lista
                                     var="c" es el nombre que le damos a cada elemento
                                     items="${listaContactos}" es la lista del Servlet --%>
                                <c:forEach var="c" items="${listaContactos}">
                                    <tr>
                                        <%-- c:out escapa caracteres especiales (seguridad XSS) --%>
                                        <td><c:out value="${c.id}"/></td>
                                        <td><c:out value="${c.nombre}"/></td>
                                        <td><c:out value="${c.apellidos}"/></td>
                                        <td><c:out value="${c.telefono}"/></td>
                                        <td>
                                            <%-- c:if muestra algo solo si la condición es verdadera --%>
                                            <c:if test="${not empty c.telefonoAlt}">
                                                <c:out value="${c.telefonoAlt}"/>
                                            </c:if>
                                            <c:if test="${empty c.telefonoAlt}">
                                                <span class="text-muted">—</span>
                                            </c:if>
                                        </td>
                                        <td>
                                            <c:if test="${not empty c.correo}">
                                                <c:out value="${c.correo}"/>
                                            </c:if>
                                            <c:if test="${empty c.correo}">
                                                <span class="text-muted">—</span>
                                            </c:if>
                                        </td>
                                        <td>
                                            <c:if test="${not empty c.redSocial}">
                                                <c:out value="${c.redSocial}"/>
                                            </c:if>
                                            <c:if test="${empty c.redSocial}">
                                                <span class="text-muted">—</span>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:otherwise>
            </c:choose>

        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
