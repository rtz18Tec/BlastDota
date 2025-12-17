package app.data;

import java.sql.PreparedStatement;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.CallableStatement;
import java.sql.Connection;

import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import app.data.interfaces.IJugador;
import app.modelos.Equipo;
import app.modelos.Jugador;
import app.utils.Database;

public class JugadorDAO implements IJugador {

	@Override
	public Integer registrar(Jugador jugador) {
		String sql = "{CALL registrarJugador(?, ?, ?, ?, ?, ?, ?)}";
		int resultado = 0;

		try {
			Connection cnx = Database.getConexion();
			CallableStatement cs = cnx.prepareCall(sql);
			
			cs.setString(1, jugador.getNickName());
			cs.setString(2, jugador.getNombre());
			cs.setInt(3, jugador.getEquipo().getId());
			cs.setString(4, jugador.getPais());
			cs.setString(5, jugador.getPosicion());
			cs.setDate(6, jugador.getFechaNacimiento());
			cs.setString(7, jugador.getGenero());

			int filasAfectadas = cs.executeUpdate();

			if (filasAfectadas > 0) {
				resultado = 1; 
			}

			cs.close();
			cnx.close();

		} catch (SQLException e) {
			System.err.println("Error en registrar: " + e.getMessage());
			e.printStackTrace();
		}
		
		return resultado;
	}

	@Override
    public Jugador buscarId(Integer id) {

        String sql = "{ CALL BuscarId(?) }";

        try (Connection cnx = Database.getConexion(); CallableStatement cs = cnx.prepareCall(sql)) {
            cs.setInt(1, id);

            try (ResultSet rs = cs.executeQuery()) {

                if (rs.next()) {

                    Equipo equipo = null;
                    int equipoId = rs.getInt("EquipoID");

                    if (!rs.wasNull()) {
                        equipo = new Equipo(equipoId, rs.getString("EquipoNombre"));
                    }
                    return new Jugador(
                        rs.getInt("ID"), 
                        rs.getString("NickName"), 
                        rs.getString("Nombre"), 
                        equipo,
                        rs.getString("Pais"), 
                        rs.getString("Posicion"),
                        rs.getDate("FechaNacimiento"), 
                        rs.getString("Genero")   
                    );
                }
            }

        } catch (SQLException e) {
            System.err.println("Error en buscarId: " + e.getMessage());
        }
        return null;
    }

	@Override
	public boolean actualizar(Jugador jugador) {
		boolean ok = false;
		String sql = "{CALL actualizarJugador(?, ?, ?, ?, ?, ?, ?, ?)}"; 
		
		try {
			Connection cnx = Database.getConexion();
			CallableStatement cs = cnx.prepareCall(sql); 
			
			cs.setInt(1, jugador.getId());
			cs.setString(2, jugador.getNickName());
			cs.setString(3, jugador.getNombre()); 
			cs.setInt(4, jugador.getEquipo().getId());
			cs.setString(5, jugador.getPais());
			cs.setString(6, jugador.getPosicion());
			cs.setDate(7, jugador.getFechaNacimiento()); 
			cs.setString(8, jugador.getGenero());
			
			int filasAfectadas = cs.executeUpdate();
			ok = filasAfectadas > 0;
			
			cs.close();
			cnx.close();
		} catch (SQLException e) { 
			e.printStackTrace();
		}
		return ok;
	}

	@Override
	public boolean eliminar(Integer id) {
		boolean ok = false;
		String sql = "DELETE FROM Jugador WHERE ID = ?";
		try {
			Connection cnx = Database.getConexion();
			PreparedStatement ps = cnx.prepareStatement(sql);
			ps.setInt(1, id);
			int filasAfectadas = ps.executeUpdate();
			ok = filasAfectadas > 0;
			ps.close();
			cnx.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return ok;
	}

	@Override
	public List<Jugador> buscarNickName(String nickName) {
		List<Jugador> jugadores = new ArrayList<>();
		String sql = "{CALL buscarNickName(?)}";

		try {
			Connection cnx = Database.getConexion();
			CallableStatement cs = cnx.prepareCall(sql);
			cs.setString(1, nickName);
			ResultSet rs = cs.executeQuery();
			while (rs.next()) {
				Jugador jugador = new Jugador(
					rs.getInt("ID"), 
					rs.getString("NickName"), 
					rs.getString("Nombre"),
					new Equipo(rs.getInt("EquipoID"), rs.getString("EquipoNombre")), 
					rs.getString("Pais"),
					rs.getString("Posicion"),
					rs.getDate("FechaNacimiento"), 
					rs.getString("Genero")     
				);
				
				jugadores.add(jugador);
			}
			rs.close();
			cs.close();
			cnx.close();

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return jugadores;
	}

	@Override
	public List<Jugador> obtenerTodo() {
		List<Jugador> jugadores = new ArrayList<>();

		String sql = "SELECT " 
				+ "    J.ID, J.NickName, J.Nombre, J.Pais, J.Posicion, "
				+ "    J.FechaNacimiento, J.Genero, "
				+ "    E.ID AS EquipoID, E.Nombre AS EquipoNombre " 
				+ "FROM Jugador J " 
				+ "LEFT JOIN Equipo E ON J.EquipoID = E.ID";

		try {
			Connection cnx = Database.getConexion();
			Statement stmt = cnx.createStatement();
			ResultSet rs = stmt.executeQuery(sql);

			while (rs.next()) {
				Equipo equipo = null;
				int equipoId = rs.getInt("EquipoID");

				if (!rs.wasNull()) {
					equipo = new Equipo(equipoId, rs.getString("EquipoNombre"));
				}

				Jugador jugador = new Jugador(
					rs.getInt("ID"), 
					rs.getString("NickName"), 
					rs.getString("Nombre"), 
					equipo,
					rs.getString("Pais"), 
					rs.getString("Posicion"),
					rs.getDate("FechaNacimiento"),
					rs.getString("Genero")     
				);
				
				jugadores.add(jugador);
			}
			rs.close();
			stmt.close();
			cnx.close();

		} catch (SQLException e) {
			System.err.println("Error en obtenerTodo(): " + e.getMessage());
			e.printStackTrace();
		}
		return jugadores;
	}

	public List<Jugador> listarPorEquipo(int idEquipo) {
		List<Jugador> jugadores = new ArrayList<>();

		String sql = "SELECT " 
				+ "    J.ID, J.NickName, J.Nombre, J.Pais, J.Posicion, "
				+ "    J.FechaNacimiento, J.Genero, " 
				+ "    E.ID AS EquipoID, E.Nombre AS EquipoNombre " 
				+ "FROM Jugador J " 
				+ "INNER JOIN Equipo E ON J.EquipoID = E.ID "
				+ "WHERE J.EquipoID = ?";

		try {
			Connection cnx = Database.getConexion();
			PreparedStatement ps = cnx.prepareStatement(sql);
			ps.setInt(1, idEquipo);
			
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				Equipo equipo = new Equipo(rs.getInt("EquipoID"), rs.getString("EquipoNombre"));

				Jugador jugador = new Jugador(
					rs.getInt("ID"), 
					rs.getString("NickName"), 
					rs.getString("Nombre"), 
					equipo,
					rs.getString("Pais"), 
					rs.getString("Posicion"),
					rs.getDate("FechaNacimiento"), 
					rs.getString("Genero")      
				);
				
				jugadores.add(jugador);
			}
			rs.close();
			ps.close();
			cnx.close();

		} catch (SQLException e) {
			System.err.println("Error en listarPorEquipo: " + e.getMessage());
			e.printStackTrace();
		}
		return jugadores;
	}
}