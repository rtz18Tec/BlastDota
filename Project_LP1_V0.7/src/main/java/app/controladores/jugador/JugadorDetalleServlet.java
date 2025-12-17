package app.controladores.jugador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import app.data.JugadorDAO;
import app.modelos.Jugador;

@WebServlet("/Jugador/Detalle")
public class JugadorDetalleServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String idStr = request.getParameter("id");
		if (idStr == null || idStr.isEmpty()) {
			response.sendRedirect(request.getContextPath() + "/Jugador/Buscar");
			return;
		}
		
		int id = Integer.parseInt(idStr);
		JugadorDAO dao = new JugadorDAO();
		Jugador jugador = dao.buscarId(id);

		request.setAttribute("atrJugador", jugador);
		request.getRequestDispatcher("/jugadorDetalle.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}
}