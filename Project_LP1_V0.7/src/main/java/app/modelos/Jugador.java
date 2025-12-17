package app.modelos;

import java.sql.Date;

public class Jugador {
	private int id;
	private String nickName;
	private String nombre;
	private Equipo equipo;
	private String pais;
	private String posicion;
	private Date fechaNacimiento;
	private String genero;

	public Jugador() {
		id = 0;
		nickName = "";
		nombre = "";
		pais = "";
		posicion = "";
		equipo = null;
		fechaNacimiento = null;
		genero = "";
	}

	public Jugador(int id, String nickName, String nombre, Equipo equipo, String pais, String posicion,
			Date fechaNacimiento, String genero) {
		super();
		this.id = id;
		this.nickName = nickName;
		this.nombre = nombre;
		this.equipo = equipo;
		this.pais = pais;
		this.posicion = posicion;
		this.fechaNacimiento = fechaNacimiento;
		this.genero = genero;
	}


	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getNickName() {
		return nickName;
	}

	public void setNickName(String nickName) {
		this.nickName = nickName;
	}

	public String getNombre() {
		return nombre;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	}

	public Equipo getEquipo() {
		return equipo;
	}

	public void setEquipo(Equipo equipo) {
		this.equipo = equipo;
	}

	public String getPais() {
		return pais;
	}

	public void setPais(String pais) {
		this.pais = pais;
	}

	public String getPosicion() {
		return posicion;
	}

	public void setPosicion(String posicion) {
		this.posicion = posicion;
	}

	public Date getFechaNacimiento() {
		return fechaNacimiento;
	}

	public void setFechaNacimiento(Date fechaNacimiento) {
		this.fechaNacimiento = fechaNacimiento;
	}

	public String getGenero() {
		return genero;
	}

	public void setGenero(String genero) {
		this.genero = genero;
	}

	@Override
	public String toString() {
		return "Jugador [id=" + id + ", nickName=" + nickName + ", nombre=" + nombre + ", equipo=" + equipo + ", pais="
				+ pais + ", posicion=" + posicion + ", fechaNacimiento=" + fechaNacimiento + ", genero=" + genero + "]";
	}

	
}