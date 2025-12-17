package app.modelos;

import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;

public class Equipo {
	private int id;
	private String nombre;
	private String servidor;
	private InputStream foto;
	private List<Jugador> jugadores;

	public Equipo() {
		id = 0;
		nombre = "";
	}

	public Equipo(int id, String nombre) {
		this.id = id;
		this.nombre = nombre;
	}
	public Equipo(int id, String nombre, String servidor) {
		this.id = id;
		this.nombre = nombre;
		this.servidor = servidor;
	}
	public Equipo(int id, String nombre, String servidor, List<Jugador> jugadores) {
		this.id = id;
		this.nombre = nombre;
		this.servidor = servidor;
		this.jugadores = jugadores;
	}

	public int getId() { return id; }
	public void setId(int id) { this.id = id; }
	public String getNombre() { return nombre; }
	public void setNombre(String nombre) { this.nombre = nombre; }
	public String getServidor() { return servidor; }
	public void setServidor(String servidor) { this.servidor = servidor; }
	public List<Jugador> getJugadores() { return jugadores; }
	public void setJugadores(List<Jugador> jugadores) { this.jugadores = jugadores; }

	public InputStream getFoto() {
		return foto;
	}

	public void setFoto(InputStream foto) {
		this.foto = foto;
	}
	// --------------------------------------------

	public void agregarJugador(Jugador jugador) {
		if (this.jugadores == null) {
			this.jugadores = new ArrayList<>();
		}
		this.jugadores.add(jugador);
		jugador.setEquipo(this);
	}
}