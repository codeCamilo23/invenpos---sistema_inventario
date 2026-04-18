package servlet;

import dao.ClienteDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.Cliente;

@WebServlet("/ClienteControlador")
public class ClienteControlador extends HttpServlet {

    private ClienteDAO cliDao = new ClienteDAO();
    private final String pagListar = "/clientes/lista.jsp";
    private final String pagNuevo = "/clientes/nuevo.jsp";

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        String accion = request.getParameter("accion");

        if (accion == null) {                          // ← agregar esto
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
            default:
                throw new AssertionError();
        }
    }

    private void registrar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Cliente obj = new Cliente();

        String idParam = request.getParameter("id");
        obj.setId(idParam != null && !idParam.isEmpty() ? Integer.parseInt(idParam) : 0);
        obj.setNombre(request.getParameter("nombre"));
        obj.setApellido(request.getParameter("apellido"));
        obj.setEmail(request.getParameter("email"));
        obj.setTelefono(request.getParameter("telefono"));
        obj.setDireccion(request.getParameter("direccion"));
        obj.setCiudad(request.getParameter("ciudad"));
        obj.setFecha_registro(new java.sql.Date(System.currentTimeMillis()));
        obj.setEstado(request.getParameter("estado"));

        int result;

        if (obj.getId() == 0) {
            result = cliDao.registrar(obj);
        } else {
            result = cliDao.editar(obj);
        }

        if (result > 0) {
            request.getSession().setAttribute("success", "Datos guardados!");
            response.sendRedirect("ClienteControlador?accion=listar");
        } else {
            request.getSession().setAttribute("error", "No se pudo guardar datos.");
            request.setAttribute("cliente", obj);
            request.getRequestDispatcher(pagNuevo).forward(request, response);
        }
    }

    private void eliminar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));

        int result = cliDao.eliminar(id);

        if (result > 0) {
            request.getSession().setAttribute("success", "Cliente con id " + id + " eliminado!");
        } else {
            request.getSession().setAttribute("error", "No se pudo eliminar cliente");
        }
        response.sendRedirect("ClienteControlador?accion=listar");
    }

    private void editar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));

        Cliente obj = cliDao.buscarPorId(id);

        if (obj != null) {
            request.setAttribute("cliente", obj);
            request.getRequestDispatcher(pagNuevo).forward(request, response);
        } else {
            request.getSession().setAttribute("error", "No se encontro cliente con ID " + id);
            response.sendRedirect("ClienteControlador?accion=listar");
        }
    }

    protected void listar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        request.setAttribute("clientes", cliDao.listarTodos());
        request.setAttribute("totalClientes", cliDao.listarTodos().size()); // ← aquí
        request.getRequestDispatcher(pagListar).forward(request, response);
    }

    private void nuevo(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("cliente", new Cliente());
        request.getRequestDispatcher(pagNuevo).forward(request, response);

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
