package app.controladores.jugador;

import java.io.IOException;
import java.sql.Date; // IMPORTANTE: Agregar esta importación para las fechas
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import app.data.EquipoDAO;
import app.data.JugadorDAO;
import app.modelos.Equipo;
import app.modelos.Jugador;
import app.modelos.Usuario;

@WebServlet("/Jugador/Editar")
public class EditarServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private JugadorDAO jugadorDAO = new JugadorDAO();
	private EquipoDAO equipoDAO = new EquipoDAO();

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		// --- BLOQUE DE SEGURIDAD
		Usuario u = (Usuario) request.getSession().getAttribute("usuario");
		if (u == null || !u.getRoles().get(0).getNombre().equals("Administrador")) {
			response.sendRedirect(request.getContextPath() + "/Jugador/Buscar");
			return; 
		}
		
		int idBuscar = Integer.parseInt(request.getParameter("id"));
		Jugador jugador = jugadorDAO.buscarId(idBuscar);
		List<Equipo> listaEquipos = equipoDAO.obtenerTodo();

		request.setAttribute("atrJugadores", jugador);
		request.setAttribute("listaEquipos", listaEquipos);
		request.getRequestDispatcher("/actualizar.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		//BLOQUE DE SEGURIDAD
		Usuario u = (Usuario) request.getSession().getAttribute("usuario");
		if (u == null || !u.getRoles().get(0).getNombre().equals("Administrador")) {
			response.sendRedirect(request.getContextPath() + "/Jugador/Buscar");
			return; 
		}

		
		try {
			int id = Integer.parseInt(request.getParameter("numId"));
			String nickName = request.getParameter("txtNickName");
			String nombre = request.getParameter("txtNombre");
			int idEquipo = Integer.parseInt(request.getParameter("cmbEquipo"));
			String pais = request.getParameter("txtPais");
			String posicion = request.getParameter("txtPosicion");
			String fechaStr = request.getParameter("txtFecha");
			String genero = request.getParameter("txtGenero");
			
			Date fechaNacimiento = null;
			if(fechaStr != null && !fechaStr.isEmpty()) {
				fechaNacimiento = Date.valueOf(fechaStr);
			}

			Jugador jugador = new Jugador(
				id, 
				nickName, 
				nombre, 
				new Equipo(idEquipo, ""),
				pais, 
				posicion,
				fechaNacimiento, 
				genero           
			);

			boolean actualizo = jugadorDAO.actualizar(jugador);

			if (actualizo) {
				request.setAttribute("atrTitulo", "¡Actualizado!");
				request.setAttribute("atrMensaje", "El jugador se actualizó correctamente.");
				request.setAttribute("atrOk", true);
			} else {
				request.setAttribute("atrTitulo", "Error");
				request.setAttribute("atrMensaje", "No se pudo actualizar el jugador.");
				request.setAttribute("atrOk", false);
			}

			request.setAttribute("atrJugadores", jugador);
			request.setAttribute("listaEquipos", equipoDAO.obtenerTodo());
			
			request.getRequestDispatcher("/actualizar.jsp").forward(request, response);

		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("listaEquipos", equipoDAO.obtenerTodo());
			request.getRequestDispatcher("/actualizar.jsp").forward(request, response);
		}
	}
}