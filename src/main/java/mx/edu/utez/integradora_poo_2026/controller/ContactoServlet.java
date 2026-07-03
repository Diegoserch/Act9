package mx.edu.utez.integradora_poo_2026.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import mx.edu.utez.integradora_poo_2026.model.Contacto;
import mx.edu.utez.integradora_poo_2026.model.dao.ContactoDao;

import java.io.IOException;
import java.util.List;

// @WebServlet le dice al servidor que este Servlet responde a la URL /contacto
@WebServlet(name = "ContactoServlet", value = "/contacto")
public class ContactoServlet extends HttpServlet {

    // Creamos UNA sola instancia del DAO para reutilizarla en todos los métodos
    private final ContactoDao contactoDao = new ContactoDao();

    // ─── doGet ────────────────────────────────────────────────────────────────
    // Se ejecuta cuando el navegador hace GET /contacto
    // Ejemplo: cuando entras a la página o te redirigen después de guardar
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Pedimos al DAO todos los contactos guardados en la BD
        List<Contacto> lista = contactoDao.getAll();

        // 2. Guardamos la lista en el "request" para que el JSP pueda leerla
        //    El nombre "listaContactos" es el que usaremos en el JSP con JSTL
        request.setAttribute("listaContactos", lista);

        // 3. Enviamos al usuario a la vista (index.jsp) donde verá el formulario y la tabla
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }

    // ─── doPost ───────────────────────────────────────────────────────────────
    // Se ejecuta cuando el usuario envía el formulario (method="post" en el HTML)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Aseguramos que el servidor lea correctamente acentos y ñ del formulario
        request.setCharacterEncoding("UTF-8");

        // 1. Leemos cada campo del formulario HTML por su atributo "name"
        String nombre      = request.getParameter("nombre");
        String apellidos   = request.getParameter("apellidos");
        String telefono    = request.getParameter("telefono");
        String telefonoAlt = request.getParameter("telefonoAlt");
        String correo      = request.getParameter("correo");
        String redSocial   = request.getParameter("redSocial");

        // 2. Creamos el objeto Contacto y llenamos sus campos con lo que llegó del form
        Contacto nuevoContacto = new Contacto();
        nuevoContacto.setNombre(nombre);
        nuevoContacto.setApellidos(apellidos);
        nuevoContacto.setTelefono(telefono);
        nuevoContacto.setTelefonoAlt(telefonoAlt);
        nuevoContacto.setCorreo(correo);
        nuevoContacto.setRedSocial(redSocial);

        // 3. Le pedimos al DAO que inserte el contacto en Oracle
        contactoDao.create(nuevoContacto);

        // 4. Redirigimos al GET /contacto para recargar la página con la lista actualizada
        //    (Patrón Post-Redirect-Get: evita que al recargar se vuelva a enviar el form)
        response.sendRedirect("contacto");
    }
}
