package app.controladores.jugador;

import java.io.IOException;
import java.sql.Date; // <--- IMPORTANTE: Importar esto para la fecha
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

/**
 * Servlet implementation class RegistrarServlet
 */
@WebServlet("/Jugador/Registrar")
public class RegistrarServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		//BLOQUE DE SEGURIDAD
		Usuario u = (Usuario) request.getSession().getAttribute("usuario");
		if (u == null || !u.getRoles().get(0).getNombre().equals("Administrador")) {
			response.sendRedirect(request.getContextPath() + "/Jugador/Buscar");
			return;
		}

		EquipoDAO equipoDAO = new EquipoDAO(); 
		List<Equipo> listaEquipos = equipoDAO.obtenerTodo(); 
		
		request.setAttribute("listaEquipos", listaEquipos);
		request.getRequestDispatcher("/registrar.jsp").forward(request, response);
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

			String nickName = request.getParameter("txtNickName");
			String nombre = request.getParameter("txtNombre");
			int equipoID = Integer.parseInt(request.getParameter("cmbEquipo"));
			String pais = request.getParameter("txtPais");
			String posicion = request.getParameter("txtPosicion");
			String fechaStr = request.getParameter("txtFecha");
			String genero = request.getParameter("txtGenero");


			Date fechaNacimiento = null;
			if(fechaStr != null && !fechaStr.isEmpty()) {
				fechaNacimiento = Date.valueOf(fechaStr);
			}


			Jugador jugador = new Jugador(
				0, 
				nickName, 
				nombre, 
				new Equipo(equipoID, ""), 
				pais, 
				posicion,
				fechaNacimiento, 
				genero           
			);

			JugadorDAO jugadorDAO = new JugadorDAO();

			int nuevoId = jugadorDAO.registrar(jugador);

			EquipoDAO equipoDAO = new EquipoDAO();
			request.setAttribute("listaEquipos", equipoDAO.obtenerTodo());

			if (nuevoId > 0) {
				request.setAttribute("ok", true);
			} else {
				request.setAttribute("ok", false);
			}

			request.getRequestDispatcher("/registrar.jsp").forward(request, response);
			
		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("ok", false);
			request.getRequestDispatcher("/registrar.jsp").forward(request, response);
		}
	}
}