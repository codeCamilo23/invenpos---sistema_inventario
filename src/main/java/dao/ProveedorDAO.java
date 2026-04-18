package dao;

import conexion.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import modelo.Proveedor;

public class ProveedorDAO {

    private Connection cn = null;
    private PreparedStatement ps = null;
    private ResultSet rs = null;

    // ── Mapear fila a objeto ──────────────────────────────────
    private Proveedor mapear(ResultSet rs) throws Exception {
        Proveedor obj = new Proveedor();
        obj.setId(rs.getInt("id"));
        obj.setProveedor(rs.getString("proveedor"));
        obj.setNit(rs.getString("nit"));
        obj.setTelefono(rs.getString("telefono"));
        obj.setEmail(rs.getString("email"));
        obj.setDireccion(rs.getString("direccion"));
        obj.setCiudad(rs.getString("ciudad"));
        return obj;
    }

    // ── LISTAR TODOS ─────────────────────────────────────────
    public ArrayList<Proveedor> listarTodos() {
        ArrayList<Proveedor> lista = new ArrayList<>();
        try {
            cn = Conexion.getConnection();
            ps = cn.prepareStatement("SELECT * FROM proveedor");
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

    // ── REGISTRAR ────────────────────────────────────────────
    public int registrar(Proveedor obj) {
        int result = 0;
        try {
            cn = Conexion.getConnection();
            String sql = "INSERT INTO proveedor (nombre, nit, telefono, email, direccion, ciudad) "
                       + "VALUES (?, ?, ?, ?, ?, ?)";
            ps = cn.prepareStatement(sql);
            
            ps.setString(1, obj.getProveedor());
            ps.setString(2, obj.getNit());
            ps.setString(3, obj.getTelefono());
            ps.setString(4, obj.getEmail());
            ps.setString(5, obj.getDireccion());
            ps.setString(6, obj.getCiudad());
            result = ps.executeUpdate();
        } catch (Exception ex) {
            ex.printStackTrace();
            System.out.println("ERROR SQL: " + ex.getMessage());
        } finally {
            cerrar();
        }
        return result;
    }

    // ── EDITAR ───────────────────────────────────────────────
    public int editar(Proveedor obj) {
        int result = 0;
        try {
            cn = Conexion.getConnection();
            String sql = "UPDATE proveedores SET proveedor=?, nit=?, telefono=?, email=?, direccion=?, ciudad=? "
                       + "WHERE id=?";
            ps = cn.prepareStatement(sql);
            ps.setString(1, obj.getProveedor());
            ps.setString(2, obj.getNit());
            ps.setString(3, obj.getTelefono());
            ps.setString(4, obj.getEmail());
            ps.setString(5, obj.getDireccion());
            ps.setString(6, obj.getCiudad());
            ps.setInt(7, obj.getId());
            result = ps.executeUpdate();
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            cerrar();
        }
        return result;
    }

    // ── ELIMINAR ─────────────────────────────────────────────
    public int eliminar(int id) {
        int result = 0;
        try {
            cn = Conexion.getConnection();
            ps = cn.prepareStatement("DELETE FROM proveedores WHERE id=?");
            ps.setInt(1, id);
            result = ps.executeUpdate();
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            cerrar();
        }
        return result;
    }

    // ── BUSCAR POR ID ────────────────────────────────────────
    public Proveedor buscarPorId(int id) {
        Proveedor obj = null;
        try {
            cn = Conexion.getConnection();
            ps = cn.prepareStatement("SELECT * FROM proveedores WHERE id=?");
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

    // ── BUSCAR POR NIT ───────────────────────────────────────
    public Proveedor buscarPorNit(String nit) {
        Proveedor obj = null;
        try {
            cn = Conexion.getConnection();
            ps = cn.prepareStatement("SELECT * FROM proveedores WHERE nit=?");
            ps.setString(1, nit);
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

    // ── CERRAR CONEXIONES ────────────────────────────────────
    private void cerrar() {
        try {
            if (rs != null) rs.close(); 
        } catch (Exception e) {}
        
        try 
        { if (ps != null) ps.close();
        } catch (Exception e) {}
        try { 
            if (cn != null) cn.close(); 
        } catch (Exception e) {}
    }
}
