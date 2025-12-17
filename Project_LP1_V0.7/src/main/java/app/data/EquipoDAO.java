package app.data;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import app.data.interfaces.IEquipo;
import app.modelos.Equipo;
import app.utils.Database;

public class EquipoDAO implements IEquipo {

	public Integer registrar(Equipo equipo) {
		String sql = "INSERT INTO Equipo (Nombre, Servidor, Logo) VALUES (?, ?, ?)";
		
		try {
			Connection cnx = Database.getConexion(); 
			PreparedStatement ps = cnx.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
			
			ps.setString(1, equipo.getNombre());
			ps.setString(2, equipo.getServidor());
			
			if (equipo.getFoto() != null) {
				ps.setBlob(3, equipo.getFoto());
			} else {
				ps.setNull(3, java.sql.Types.BLOB);
			}

			int filasAfectadas = ps.executeUpdate();
			if (filasAfectadas > 0) {
				ResultSet rs = ps.getGeneratedKeys();
				if(rs.next()) {
				   equipo.setId(rs.getInt(1));
				}
				rs.close();
			}
			ps.close();
			cnx.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return equipo.getId();
	}
    
	public List<Equipo> obtenerTodo() {
	    List<Equipo> lista = new ArrayList<>();
	    String sql = "SELECT ID, Nombre, Servidor FROM equipo"; 

	    try (Connection cnx = Database.getConexion();
	         PreparedStatement ps = cnx.prepareStatement(sql);
	         ResultSet rs = ps.executeQuery()) {

	        while (rs.next()) {
	            lista.add(new Equipo(
	                rs.getInt("ID"),
	                rs.getString("Nombre"),
	                rs.getString("Servidor")
	            ));
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return lista;
	}

	public boolean actualizar(Equipo equipo) {
	    boolean ok = false;
	    String sql = "";
	    if (equipo.getFoto() != null) {
	        sql = "UPDATE Equipo SET Nombre = ?, Servidor = ?, Logo = ? WHERE ID = ?";
	    } else {
	        sql = "UPDATE Equipo SET Nombre = ?, Servidor = ? WHERE ID = ?";
	    }

	    try (java.sql.Connection cnx = Database.getConexion();
	         java.sql.PreparedStatement ps = cnx.prepareStatement(sql)) {

	        ps.setString(1, equipo.getNombre());
	        ps.setString(2, equipo.getServidor());

	        if (equipo.getFoto() != null) {
	            ps.setBlob(3, equipo.getFoto());
	            ps.setInt(4, equipo.getId());
	        } else {
	            ps.setInt(3, equipo.getId());
	        }

	        int filasAfectadas = ps.executeUpdate();
	        ok = filasAfectadas > 0;

	    } catch (java.sql.SQLException e) {
	        e.printStackTrace();
	    }
	    return ok;
	}

	@Override
	public Equipo buscarId(Integer id) {
		Equipo eq = null;
		String sql = "SELECT ID, Nombre FROM Equipo WHERE ID = ?";

		try (Connection cnx = Database.getConexion(); PreparedStatement ps = cnx.prepareStatement(sql)) {
			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					eq = new Equipo(rs.getInt("ID"), rs.getString("Nombre"));
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return eq;
	}

	@Override
	public boolean eliminar(Integer id) {
		boolean ok = false;
		String sql = "DELETE FROM Equipo WHERE ID = ?";

		try (Connection cnx = Database.getConexion(); PreparedStatement ps = cnx.prepareStatement(sql)) {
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
	public List<Equipo> buscarNombre(String nombre) {
		List<Equipo> equipos = new ArrayList<>();
		String sql = "{CALL buscarNombre(?)}";
		
		try {
			Connection cnx = Database.getConexion();
			CallableStatement cs = cnx.prepareCall(sql);
			cs.setString(1, nombre);
			ResultSet rs = cs.executeQuery();
			while (rs.next()) {
				Equipo equipo = new Equipo(
						rs.getInt("ID"),
						rs.getString("Nombre"),
						rs.getString("Servidor")
						);
				equipos.add(equipo);
			}
			rs.close();
			cs.close();
			cnx.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return equipos;
	}

	public void listarImg(int id, javax.servlet.http.HttpServletResponse response) {
	    String sql = "SELECT Logo FROM Equipo WHERE ID = ?";
	    java.io.InputStream inputStream = null;
	    java.io.OutputStream outputStream = null;
	    java.io.BufferedInputStream bufferedInputStream = null;
	    java.io.BufferedOutputStream bufferedOutputStream = null;
	    
	    try {
	        outputStream = response.getOutputStream();
	        java.sql.Connection cnx = Database.getConexion();
	        java.sql.PreparedStatement ps = cnx.prepareStatement(sql);
	        ps.setInt(1, id);
	        java.sql.ResultSet rs = ps.executeQuery();
	        
	        if (rs.next()) {
	            inputStream = rs.getBinaryStream("Logo");
	        }
	    
	        if (inputStream != null) {
	            bufferedInputStream = new java.io.BufferedInputStream(inputStream);
	            bufferedOutputStream = new java.io.BufferedOutputStream(outputStream);
	            int i = 0;
	            while ((i = bufferedInputStream.read()) != -1) {
	                bufferedOutputStream.write(i);
	            }
	        }
	        
	        if(inputStream != null) inputStream.close();
	        if(outputStream != null) outputStream.close();
	        if(rs != null) rs.close();
	        if(ps != null) ps.close();
	        if(cnx != null) cnx.close();
	        
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}
}