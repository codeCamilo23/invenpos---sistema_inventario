package modelo;

import java.sql.Timestamp;

public class Movimiento {

    private int id;
    private int producto_id;
    private String nombreProducto; // campo auxiliar para JOIN
    private String tipo;           // "entrada" o "salida"
    private int cantidad;
    private String descripcion;
    private Timestamp fecha;

    public Movimiento() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getProducto_id() { return producto_id; }
    public void setProducto_id(int producto_id) { this.producto_id = producto_id; }

    public String getNombreProducto() { return nombreProducto; }
    public void setNombreProducto(String nombreProducto) { this.nombreProducto = nombreProducto; }

    public String getTipo() { return tipo; }
    public void setTipo(String tipo) { this.tipo = tipo; }

    public int getCantidad() { return cantidad; }
    public void setCantidad(int cantidad) { this.cantidad = cantidad; }

    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }

    public Timestamp getFecha() { return fecha; }
    public void setFecha(Timestamp fecha) { this.fecha = fecha; }
}
