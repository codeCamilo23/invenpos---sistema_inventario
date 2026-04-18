package servlet;

import dao.ProveedorDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.Proveedor;
import java.util.ArrayList;

@WebServlet("/ProveedorControlador")
public class ProveedorControlador extends HttpServlet {

    private ProveedorDAO provDao = new ProveedorDAO();
    private final String pagListar = "/proveedores/lista.jsp";
    private final String pagNuevo  = "/proveedores/nuevo.jsp";

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        String accion = request.getParameter("accion");

        if (accion == null) {
            listar(request, response);
            return;
        }

        switch (accion.toLowerCase()) {
            case "listar":
                listar(request, response);
                break;
            case "nuevo":
                nuevo(request, response);
                break;
            case "registrar":
                registrar(request, response);
                break;
            case "editar":
                editar(request, response);
                break;
            case "eliminar":
                eliminar(request, response);
                break;
            case "buscar":
                buscar(request, response);
                break;
            default:
                listar(request, response);
        }
    }

    // ── LISTAR ───────────────────────────────────────────────
    private void listar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        ArrayList<Proveedor> lista = provDao.listarTodos();
        request.setAttribute("proveedores", lista);
        request.setAttribute("totalProveedores", lista.size());
        request.getRequestDispatcher(pagListar).forward(request, response);
    }

    // ── NUEVO ────────────────────────────────────────────────
    private void nuevo(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("proveedor", new Proveedor());
        request.getRequestDispatcher(pagNuevo).forward(request, response);
    }

    // ── REGISTRAR / EDITAR ───────────────────────────────────
    private void registrar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Proveedor obj = new Proveedor();
        String idParam = request.getParameter("id");
        obj.setId(idParam != null && !idParam.isEmpty() ? Integer.parseInt(idParam) : 0);
        obj.setProveedor(request.getParameter("proveedor"));
        obj.setNit(request.getParameter("nit"));
        obj.setTelefono(request.getParameter("telefono"));
        obj.setEmail(request.getParameter("email"));
        obj.setDireccion(request.getParameter("direccion"));
        obj.setCiudad(request.getParameter("ciudad"));

        int result = (obj.getId() == 0) ? provDao.registrar(obj) : provDao.editar(obj);

        if (result > 0) {
            request.getSession().setAttribute("success",
                obj.getId() == 0 ? "Proveedor registrado correctamente." : "Proveedor actualizado correctamente.");
            response.sendRedirect("ProveedorControlador?accion=listar");
        } else {
            request.getSession().setAttribute("error", "No se pudo guardar el proveedor.");
            request.setAttribute("proveedor", obj);
            request.getRequestDispatcher(pagNuevo).forward(request, response);
        }
    }

    // ── EDITAR (cargar formulario) ────────────────────────────
    private void editar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Proveedor obj = provDao.buscarPorId(id);
        if (obj != null) {
            request.setAttribute("proveedor", obj);
            request.getRequestDispatcher(pagNuevo).forward(request, response);
        } else {
            request.getSession().setAttribute("error", "No se encontró proveedor con ID " + id);
            response.sendRedirect("ProveedorControlador?accion=listar");
        }
    }

    // ── ELIMINAR ─────────────────────────────────────────────
    private void eliminar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        int result = provDao.eliminar(id);
        if (result > 0) {
            request.getSession().setAttribute("success", "Proveedor eliminado correctamente.");
        } else {
            request.getSession().setAttribute("error", "No se pudo eliminar el proveedor.");
        }
        response.sendRedirect("ProveedorControlador?accion=listar");
    }

    // ── BUSCAR POR NIT ───────────────────────────────────────
    private void buscar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String nit = request.getParameter("nit");
        Proveedor obj = provDao.buscarPorNit(nit);
        if (obj != null) {
            request.setAttribute("proveedor", obj);
            request.getRequestDispatcher(pagNuevo).forward(request, response);
        } else {
            request.getSession().setAttribute("error", "No se encontró proveedor con NIT: " + nit);
            response.sendRedirect("ProveedorControlador?accion=listar");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException { processRequest(request, response); }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException { processRequest(request, response); }
}
