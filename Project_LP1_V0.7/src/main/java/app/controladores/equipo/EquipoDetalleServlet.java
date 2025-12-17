package app.controladores.equipo;

import java.io.IOException;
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

/**
 * Servlet implementation class EquipoDetalleServlet
 */
@WebServlet("/Equipo/Detalle")
public class EquipoDetalleServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int idEquipo = Integer.parseInt(request.getParameter("id"));
		EquipoDAO equipoDAO = new EquipoDAO();
		Equipo equipo = equipoDAO.buscarId(idEquipo);

		JugadorDAO jugadorDAO = new JugadorDAO();
		List<Jugador> roster = jugadorDAO.listarPorEquipo(idEquipo);

		request.setAttribute("atrEquipo", equipo);
		request.setAttribute("atrRoster", roster);

		request.getRequestDispatcher("/equipoDetalle.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}

}