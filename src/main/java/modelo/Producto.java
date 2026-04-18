package modelo;

public class Producto {

    private int id;
    private String codigo;
    private String nombre;
    private String descripcion;
    private double precio_compra;
    private double precio_venta;
    private int stock;
    private String categoria;
    private int proveedor_id;
    private String nombreProveedor; // campo auxiliar para JOIN
    private String estado;

    public Producto() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getCodigo() { return codigo; }
    public void setCodigo(String codigo) { this.codigo = codigo; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }

    public double getPrecio_compra() { return precio_compra; }
    public void setPrecio_compra(double precio_compra) { this.precio_compra = precio_compra; }

    public double getPrecio_venta() { return precio_venta; }
    public void setPrecio_venta(double precio_venta) { this.precio_venta = precio_venta; }

    public int getStock() { return stock; }
    public void setStock(int stock) { this.stock = stock; }

    public String getCategoria() { return categoria; }
    public void setCategoria(String categoria) { this.categoria = categoria; }

    public int getProveedor_id() { return proveedor_id; }
    public void setProveedor_id(int proveedor_id) { this.proveedor_id = proveedor_id; }

    public String getNombreProveedor() { return nombreProveedor; }
    public void setNombreProveedor(String nombreProveedor) { this.nombreProveedor = nombreProveedor; }

    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }
}
