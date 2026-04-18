 package dao;

import conexion.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import modelo.Movimiento;

public class MovimientoDAO {

    private Connection cn = null;
    private PreparedStatement ps = null;
    private ResultSet rs = null;

    private Movimiento mapear(ResultSet rs) throws Exception {
        Movimiento obj = new Movimiento();
        obj.setId(rs.getInt("id"));
        obj.setProducto_id(rs.getInt("producto_id"));
        obj.setTipo(rs.getString("tipo"));
        obj.setCantidad(rs.getInt("cantidad"));
        obj.setDescripcion(rs.getString("descripcion"));
        obj.setFecha(rs.getTimestamp("fecha"));
        try { obj.setNombreProducto(rs.getString("nombreProducto")); } catch (Exception ignored) {}
        return obj;
    }

    // ── REGISTRAR MOVIMIENTO ──────────────────────────────────
    public int registrar(Movimiento obj) {
        int result = 0;
        try {
            cn = Conexion.getConnection();
            String sql = "INSERT INTO movimientos_inventario (producto_id, tipo, cantidad, descripcion) "
                       + "VALUES (?, ?, ?, ?)";
            ps = cn.prepareStatement(sql);
            ps.setInt(1, obj.getProducto_id());
            ps.setString(2, obj.getTipo());
            ps.setInt(3, obj.getCantidad());
            ps.setString(4, obj.getDescripcion());
            result = ps.executeUpdate();
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            cerrar();
        }
        return result;
    }

    // ── LISTAR TODOS ──────────────────────────────────────────
    public ArrayList<Movimiento> listarTodos() {
        ArrayList<Movimiento> lista = new ArrayList<>();
        try {
            cn = Conexion.getConnection();
            String sql = "SELECT m.*, p.nombre AS nombreProducto "
                       + "FROM movimientos_inventario m "
                       + "JOIN productos p ON m.producto_id = p.id "
                       + "ORDER BY m.fecha DESC";
            ps = cn.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) lista.add(mapear(rs));
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            cerrar();
        }
        return lista;
    }

    // ── LISTAR POR PRODUCTO ───────────────────────────────────
    public ArrayList<Movimiento> listarPorProducto(int productoId) {
        ArrayList<Movimiento> lista = new ArrayList<>();
        try {
            cn = Conexion.getConnection();
            String sql = "SELECT m.*, p.nombre AS nombreProducto "
                       + "FROM movimientos_inventario m "
                       + "JOIN productos p ON m.producto_id = p.id "
                       + "WHERE m.producto_id=? ORDER BY m.fecha DESC";
            ps = cn.prepareStatement(sql);
            ps.setInt(1, productoId);
            rs = ps.executeQuery();
            while (rs.next()) lista.add(mapear(rs));
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            cerrar();
        }
        return lista;
    }

    private void cerrar() {
        try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (ps != null) ps.close(); } catch (Exception e) {}
        try { if (cn != null) cn.close(); } catch (Exception e) {}
    }
}
