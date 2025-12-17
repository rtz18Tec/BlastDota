package app.data.interfaces;

import java.util.List;

import app.modelos.Equipo;


public interface IEquipo extends ICRUD<Equipo, Integer> {
	List<Equipo> buscarNombre(String nombre);
}
