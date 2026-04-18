package servlet;

import dao.MovimientoDAO;
import dao.ProductoDAO;
import dao.ProveedorDAO;
import java.io.IOException;
import java.util.ArrayList;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.Movimiento;
import modelo.Producto;

@WebServlet("/ProductoControlador")
public class ProductoControlador extends HttpServlet {

    private ProductoDAO prodDao  = new ProductoDAO();
    private MovimientoDAO movDao = new MovimientoDAO();
    private ProveedorDAO  provDao = new ProveedorDAO();

    private final String pagListar    = "/producto/lista.jsp";
    private final String pagNuevo     = "/producto/nuevo.jsp";
    private final String pagInventario = "/producto/inventario.jsp";

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        String accion = request.getParameter("accion");
        if (accion == null) { listar(request, response); return; }

        switch (accion.toLowerCase()) {
            case "listar":      listar(request, response);      break;
            case "nuevo":       nuevo(request, response);       break;
            case "registrar":   registrar(request, response);   break;
            case "editar":      editar(request, response);      break;
            case "eliminar":    eliminar(request, response);    break;
            case "inventario":  inventario(request, response);  break;
            case "movimiento":  movimiento(request, response);  break;
            default:            listar(request, response);
        }
    }

    // ── LISTAR PRODUCTOS ──────────────────────────────────────
    private void listar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        ArrayList<Producto> lista = prodDao.listarTodos();
        request.setAttribute("productos", lista);
        request.setAttribute("totalProductos", lista.size());
        request.setAttribute("stockBajo", prodDao.listarStockBajo(5));
        request.getRequestDispatcher(pagListar).forward(request, response);
    }

    // ── NUEVO PRODUCTO ────────────────────────────────────────
    private void nuevo(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("producto", new Producto());
        request.setAttribute("proveedores", provDao.listarTodos());
        request.getRequestDispatcher(pagNuevo).forward(request, response);
    }

    // ── REGISTRAR / ACTUALIZAR ────────────────────────────────
    private void registrar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Producto obj = new Producto();
        String idParam = request.getParameter("id");
        obj.setId(idParam != null && !idParam.isEmpty() ? Integer.parseInt(idParam) : 0);
        obj.setCodigo(request.getParameter("codigo"));
        obj.setNombre(request.getParameter("nombre"));
        obj.setDescripcion(request.getParameter("descripcion"));
        obj.setPrecio_compra(Double.parseDouble(request.getParameter("precio_compra")));
        obj.setPrecio_venta(Double.parseDouble(request.getParameter("precio_venta")));
        obj.setStock(Integer.parseInt(request.getParameter("stock")));
        obj.setCategoria(request.getParameter("categoria"));
        String provId = request.getParameter("proveedor_id");
        obj.setProveedor_id(provId != null && !provId.isEmpty() ? Integer.parseInt(provId) : 0);
        obj.setEstado(request.getParameter("estado"));

        int result = (obj.getId() == 0) ? prodDao.registrar(obj) : prodDao.editar(obj);

        if (result > 0) {
            request.getSession().setAttribute("success",
                obj.getId() == 0 ? "Producto registrado correctamente." : "Producto actualizado correctamente.");
            response.sendRedirect("ProductoControlador?accion=listar");
        } else {
            request.getSession().setAttribute("error", "No se pudo guardar el producto.");
            request.setAttribute("producto", obj);
            request.setAttribute("proveedores", provDao.listarTodos());
            request.getRequestDispatcher(pagNuevo).forward(request, response);
        }
    }

    // ── CARGAR FORMULARIO EDITAR ──────────────────────────────
    private void editar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Producto obj = prodDao.buscarPorId(id);
        if (obj != null) {
            request.setAttribute("producto", obj);
            request.setAttribute("proveedores", provDao.listarTodos());
            request.getRequestDispatcher(pagNuevo).forward(request, response);
        } else {
            request.getSession().setAttribute("error", "Producto no encontrado.");
            response.sendRedirect("ProductoControlador?accion=listar");
        }
    }

    // ── ELIMINAR ──────────────────────────────────────────────
    private void eliminar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        int result = prodDao.eliminar(id);
        if (result > 0) {
            request.getSession().setAttribute("success", "Producto eliminado correctamente.");
        } else {
            request.getSession().setAttribute("error", "No se pudo eliminar el producto.");
        }
        response.sendRedirect("ProductoControlador?accion=listar");
    }

    // ── VER INVENTARIO / MOVIMIENTOS ──────────────────────────
    private void inventario(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String pidParam = request.getParameter("producto_id");
        if (pidParam != null && !pidParam.isEmpty()) {
            int pid = Integer.parseInt(pidParam);
            request.setAttribute("movimientos", movDao.listarPorProducto(pid));
            request.setAttribute("productoFiltro", prodDao.buscarPorId(pid));
        } else {
            request.setAttribute("movimientos", movDao.listarTodos());
        }
        request.setAttribute("productos", prodDao.listarTodos());
        request.getRequestDispatcher(pagInventario).forward(request, response);
    }

    // ── REGISTRAR MOVIMIENTO (entrada / salida) ───────────────
    
    private void movimiento(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int productoId = Integer.parseInt(request.getParameter("producto_id"));
        String tipo    = request.getParameter("tipo");
        int cantidad   = Integer.parseInt(request.getParameter("cantidad"));
        String desc    = request.getParameter("descripcion");

        Producto prod = prodDao.buscarPorId(productoId);
        if (prod == null) {
            request.getSession().setAttribute("error", "Producto no encontrado.");
            response.sendRedirect("ProductoControlador?accion=inventario");
            return;
        }

        // Calcular nuevo stock
        int nuevoStock;
        if ("entrada".equals(tipo)) {
            nuevoStock = prod.getStock() + cantidad;
        } else {
            if (cantidad > prod.getStock()) {
                request.getSession().setAttribute("error",
                    "Stock insuficiente. Stock actual: " + prod.getStock());
                response.sendRedirect("ProductoControlador?accion=inventario");
                return;
            }
            nuevoStock = prod.getStock() - cantidad;
        }

        // Actualizar stock en productos
        prodDao.actualizarStock(productoId, nuevoStock);

        // Registrar movimiento
        Movimiento mov = new Movimiento();
        mov.setProducto_id(productoId);
        mov.setTipo(tipo);
        mov.setCantidad(cantidad);
        mov.setDescripcion(desc);
        movDao.registrar(mov);

        request.getSession().setAttribute("success",
            tipo.equals("entrada") ? "Entrada registrada. Stock actualizado a " + nuevoStock + " unidades."
                                   : "Salida registrada. Stock actualizado a " + nuevoStock + " unidades.");
        response.sendRedirect("ProductoControlador?accion=inventario");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException { processRequest(req, res); }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException { processRequest(req, res); }
}
