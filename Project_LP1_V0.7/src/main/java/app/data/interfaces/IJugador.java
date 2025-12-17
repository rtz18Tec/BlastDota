package app.data.interfaces;

import java.util.List;

import app.modelos.Jugador;

public interface IJugador extends ICRUD<Jugador, Integer> {
	List<Jugador> buscarNickName(String nickName);
}
