package mx.edu.utez.integradora_poo_2026.model;

public class Contacto {

    // ─── Atributos / Campos ────────────────────────────────────────────────────
    // Corresponden exactamente a las columnas de la tabla CONTACTOS en Oracle
    private int id;
    private String nombre;
    private String apellidos;
    private String telefono;
    private String telefonoAlt;   // telefono_alt en la BD
    private String correo;
    private String redSocial;     // red_social en la BD

    // ─── Constructor vacío ─────────────────────────────────────────────────────
    // Necesario para que el DAO pueda crear objetos y luego llenarlos con setters
    public Contacto() {
    }

    // ─── Constructor completo ──────────────────────────────────────────────────
    // Útil cuando queremos crear un contacto con todos los datos de golpe
    public Contacto(int id, String nombre, String apellidos,
                    String telefono, String telefonoAlt,
                    String correo, String redSocial) {
        this.id = id;
        this.nombre = nombre;
        this.apellidos = apellidos;
        this.telefono = telefono;
        this.telefonoAlt = telefonoAlt;
        this.correo = correo;
        this.redSocial = redSocial;
    }

    // ─── Getters y Setters ─────────────────────────────────────────────────────
    // Permiten leer y escribir los valores de cada campo desde otras clases

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getApellidos() {
        return apellidos;
    }

    public void setApellidos(String apellidos) {
        this.apellidos = apellidos;
    }

    public String getTelefono() {
        return telefono;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    public String getTelefonoAlt() {
        return telefonoAlt;
    }

    public void setTelefonoAlt(String telefonoAlt) {
        this.telefonoAlt = telefonoAlt;
    }

    public String getCorreo() {
        return correo;
    }

    public void setCorreo(String correo) {
        this.correo = correo;
    }

    public String getRedSocial() {
        return redSocial;
    }

    public void setRedSocial(String redSocial) {
        this.redSocial = redSocial;
    }

    // ─── toString ──────────────────────────────────────────────────────────────
    // Útil para debugging: imprime el contacto en consola de forma legible
    @Override
    public String toString() {
        return "Contacto{" +
                "id=" + id +
                ", nombre='" + nombre + '\'' +
                ", apellidos='" + apellidos + '\'' +
                ", telefono='" + telefono + '\'' +
                ", telefonoAlt='" + telefonoAlt + '\'' +
                ", correo='" + correo + '\'' +
                ", redSocial='" + redSocial + '\'' +
                '}';
    }
}
