package dao;

import conexion.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.sql.SQLException;        // ❌ Faltaba este import
import modelo.Cliente;
import java.sql.Date;

public class ClienteDAO {

    private Connection cn = null;
    private PreparedStatement ps = null;
    private ResultSet rs = null;

    public ArrayList<Cliente> listarTodos() {
        ArrayList<Cliente> lista = new ArrayList<>();
        try {
            cn = Conexion.getConnection();
            String sql = "SELECT * FROM clientes";
            ps = cn.prepareStatement(sql);
            rs = ps.executeQuery();

            while (rs.next()) {
                Cliente obj = new Cliente();
                obj.setId(rs.getInt("id"));
                obj.setNombre(rs.getString("nombre"));
                obj.setApellido(rs.getString("apellido"));
                obj.setEmail(rs.getString("email"));
                obj.setTelefono(rs.getString("telefono"));
                obj.setCiudad(rs.getString("ciudad"));
                obj.setFecha_registro(rs.getDate("fecha_registro"));
                obj.setEstado(rs.getString("estado"));
                lista.add(obj);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            try {
                if (cn != null) {
                    cn.close();
                }
                if (rs != null) {
                    rs.close();
                }
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception ex) {

            }
        }

        return lista;
    }

    public int registrar(Cliente obj) {
        int result = 0;

        try {
            cn = Conexion.getConnection();
            String sql = "INSERT INTO clientes (nombre,apellido, email, telefono,direccion,ciudad,fecha_registro,estado) "
                    + "VALUES (?,?,?,?,?,?,?,?)";
            ps = cn.prepareStatement(sql);
            ps.setString(1, obj.getNombre());
            ps.setString(2, obj.getApellido());
            ps.setString(3, obj.getEmail());
            ps.setString(4, obj.getTelefono());
            ps.setString(5, obj.getDireccion());
            ps.setString(6, obj.getCiudad());
            ps.setDate(7, obj.getFecha_registro());
            ps.setString(8, obj.getEstado());
            result = ps.executeUpdate();

        } catch (Exception ex) {
            ex.printStackTrace();
            System.out.println("ERROR SQL:" + ex.getMessage()); // ← agrega esta línea
        } finally {
            try {
                if (cn != null) {
                    cn.close();
                }
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception ex) {

            }
        }

        return result;
    }

    public int editar(Cliente obj) {
        int result = 0;

        try {
            cn = Conexion.getConnection();
            String sql = "UPDATE clientes SET nombre=?,apellido=?, email=?, telefono=?,direccion=?,ciudad=?,fecha_registro=?,estado=? "
                    + "WHERE id =?";

            ps = cn.prepareStatement(sql);
            ps.setString(1, obj.getNombre());
            ps.setString(2, obj.getApellido());
            ps.setString(3, obj.getEmail());
            ps.setString(4, obj.getTelefono());
            ps.setString(5, obj.getDireccion());
            ps.setString(6, obj.getCiudad());
            ps.setDate(7, obj.getFecha_registro());
            ps.setString(8, obj.getEstado());
            result = ps.executeUpdate();

        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            try {
                if (cn != null) {
                    cn.close();
                }
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception ex) {

            }
        }

        return result;
    }

    // DELETE
    public int eliminar(int id) {
        int result = 0;

        try {
            cn = Conexion.getConnection();
            String sql = "DELETE FROM clientes WHERE id=?";
            ps = cn.prepareStatement(sql);
            ps.setInt(1, id);
            result = ps.executeUpdate();
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            try {
                if (cn != null) {
                    cn.close();
                }
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception ex) {

            }
        }

        return result;
    }
    // READ - Obtener uno por ID (para editar)

    public Cliente buscarPorId(int id) {
        Cliente obj = null;

        try {
            cn = Conexion.getConnection();
            String sql = "select * from clientes where id = ?";
            ps = cn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();

            if (rs.next()) {
                obj = new Cliente();
                obj.setId(rs.getInt("id"));
                obj.setNombre(rs.getString("nombre"));
                obj.setApellido(rs.getString("apellido"));
                obj.setEmail(rs.getString("email"));
                obj.setTelefono(rs.getString("telefono"));
                obj.setDireccion(rs.getString("direccion"));
                obj.setCiudad(rs.getString("ciudad"));
                obj.setFecha_registro(rs.getDate("fecha_registro"));
                obj.setEstado(rs.getString("estado"));
            }
        }catch (Exception ex){
            ex.printStackTrace();
        }finally {
            try {
                if (cn != null) {
                    cn.close();
                }
                if (rs != null) {
                    rs.close();
                }
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception ex) {
                
            }
        }
        
        return obj;
    }
}