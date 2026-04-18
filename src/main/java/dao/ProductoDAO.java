package dao;

import conexion.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import modelo.Producto;

public class ProductoDAO {

    private Connection cn = null;
    private PreparedStatement ps = null;
    private ResultSet rs = null;

    // ── Mapear fila ───────────────────────────────────────────
    private Producto mapear(ResultSet rs) throws Exception {
        Producto obj = new Producto();
        obj.setId(rs.getInt("id"));
        obj.setCodigo(rs.getString("codigo"));
        obj.setNombre(rs.getString("nombre"));
        obj.setDescripcion(rs.getString("descripcion"));
        obj.setPrecio_compra(rs.getDouble("precio_compra"));
        obj.setPrecio_venta(rs.getDouble("precio_venta"));
        obj.setStock(rs.getInt("stock"));
        obj.setCategoria(rs.getString("categoria"));
        obj.setProveedor_id(rs.getInt("proveedor_id"));
        obj.setEstado(rs.getString("estado"));
        // nombreProveedor viene del JOIN (puede no existir en todas las queries)
        try {
            obj.setNombreProveedor(rs.getString("nombreProveedor"));
        } catch (Exception ignored) {
        }
        return obj;
    }

    // ── LISTAR TODOS (con nombre proveedor) ───────────────────
    public ArrayList<Producto> listarTodos() {
        ArrayList<Producto> lista = new ArrayList<>();
        try {
            cn = Conexion.getConnection();
            //String sql = "SELECT p.*, pr.proveedor AS nombreProveedor "
                //   + "FROM productos p "
                 //   + "LEFT JOIN proveedores pr ON p.proveedor_id = pr.id "
                 //   + "ORDER BY p.nombre";
            String sql = "SELECT * FROM productos ORDER BY nombre";
            ps = cn.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                lista.add(mapear(rs));
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            cerrar();
        }
        return lista;
    }

    // ── LISTAR STOCK BAJO (stock <= 5) ────────────────────────
    public ArrayList<Producto> listarStockBajo(int minimo) {
        ArrayList<Producto> lista = new ArrayList<>();
        try {
            cn = Conexion.getConnection();
            String sql = "SELECT p.*, pr.proveedor AS nombreProveedor "
                    + "FROM productos p "
                    + "LEFT JOIN proveedores pr ON p.proveedor_id = pr.id "
                    + "WHERE p.stock <= ? ORDER BY p.stock ASC";
            ps = cn.prepareStatement(sql);
            ps.setInt(1, minimo);
            rs = ps.executeQuery();
            while (rs.next()) {
                lista.add(mapear(rs));
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            cerrar();
        }
        return lista;
    }

    // ── REGISTRAR ─────────────────────────────────────────────
    public int registrar(Producto obj) {
        int result = 0;
        try {
            cn = Conexion.getConnection();
            String sql = "INSERT INTO productos (codigo, nombre, descripcion, precio_compra, precio_venta, stock, categoria, proveedor_id, estado) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
            ps = cn.prepareStatement(sql);
            ps.setString(1, obj.getCodigo());
            ps.setString(2, obj.getNombre());
            ps.setString(3, obj.getDescripcion());
            ps.setDouble(4, obj.getPrecio_compra());
            ps.setDouble(5, obj.getPrecio_venta());
            ps.setInt(6, obj.getStock());
            ps.setString(7, obj.getCategoria());
            ps.setInt(8, obj.getProveedor_id());
            ps.setString(9, obj.getEstado());

       
          
            result = ps.executeUpdate();
        } catch (Exception ex) {
            ex.printStackTrace();
            System.out.println("ERROR SQL: " + ex.getMessage());
        } finally {
            cerrar();
        }
        return result;
    }

    // ── EDITAR ────────────────────────────────────────────────
    public int editar(Producto obj) {
        int result = 0;
        try {
            cn = Conexion.getConnection();
            String sql = "UPDATE productos SET codigo=?, nombre=?, descripcion=?, precio_compra=?, "
                    + "precio_venta=?, stock=?, categoria=?, proveedor_id=?, estado=? WHERE id=?";
            ps = cn.prepareStatement(sql);
            ps.setString(1, obj.getCodigo());
            ps.setString(2, obj.getNombre());
            ps.setString(3, obj.getDescripcion());
            ps.setDouble(4, obj.getPrecio_compra());
            ps.setDouble(5, obj.getPrecio_venta());
            ps.setInt(6, obj.getStock());
            ps.setString(7, obj.getCategoria());
            ps.setInt(8, obj.getProveedor_id());
            ps.setString(9, obj.getEstado());
            ps.setInt(10, obj.getId());
            result = ps.executeUpdate();
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            cerrar();
        }
        return result;
    }

    // ── ELIMINAR ──────────────────────────────────────────────
    public int eliminar(int id) {
        int result = 0;
        try {
            cn = Conexion.getConnection();
            ps = cn.prepareStatement("DELETE FROM productos WHERE id=?");
            ps.setInt(1, id);
            result = ps.executeUpdate();
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            cerrar();
        }
        return result;
    }

    // ── BUSCAR POR ID ─────────────────────────────────────────
    public Producto buscarPorId(int id) {
        Producto obj = null;
        try {
            cn = Conexion.getConnection();
            String sql = "SELECT p.*, pr.proveedor AS nombreProveedor "
                    + "FROM productos p "
                    + "LEFT JOIN proveedores pr ON p.proveedor_id = pr.id "
                    + "WHERE p.id=?";
            ps = cn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                obj = mapear(rs);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            cerrar();
        }
        return obj;
    }

    // ── BUSCAR POR CÓDIGO ─────────────────────────────────────
    public Producto buscarPorCodigo(String codigo) {
        Producto obj = null;
        try {
            cn = Conexion.getConnection();
            ps = cn.prepareStatement("SELECT * FROM productos WHERE codigo=?");
            ps.setString(1, codigo);
            rs = ps.executeQuery();
            if (rs.next()) {
                obj = mapear(rs);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            cerrar();
        }
        return obj;
    }

    // ── ACTUALIZAR STOCK ──────────────────────────────────────
    public int actualizarStock(int productoId, int nuevoStock) {
        int result = 0;
        try {
            cn = Conexion.getConnection();
            ps = cn.prepareStatement("UPDATE productos SET stock=? WHERE id=?");
            ps.setInt(1, nuevoStock);
            ps.setInt(2, productoId);
            result = ps.executeUpdate();
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            cerrar();
        }
        return result;
    }

    // ── TOTAL PRODUCTOS ───────────────────────────────────────
    public int contarTotal() {
        int total = 0;
        try {
            cn = Conexion.getConnection();
            ps = cn.prepareStatement("SELECT COUNT(*) FROM productos");
            rs = ps.executeQuery();
            if (rs.next()) {
                total = rs.getInt(1);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            cerrar();
        }
        return total;
    }

    private void cerrar() {
        try {
            if (rs != null) {
                rs.close();
            }
        } catch (Exception e) {
        }
        try {
            if (ps != null) {
                ps.close();
            }
        } catch (Exception e) {
        }
        try {
            if (cn != null) {
                cn.close();
            }
        } catch (Exception e) {
        }
    }
}
