package app.controladores.jugador;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import app.data.JugadorDAO;

/**
 * Servlet implementation class BuscarServlet
 */
@WebServlet("/Jugador/Buscar")
public class BuscarServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setAttribute("ok", request.getParameter("ok"));
		JugadorDAO jugadorDAO = new JugadorDAO();
		request.setAttribute("atrJugadores", jugadorDAO.obtenerTodo());

		request.getRequestDispatcher("/buscar.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String nickName = request.getParameter("txtNickName");
		JugadorDAO jugadorDAO = new JugadorDAO();
		request.setAttribute("atrJugadores", jugadorDAO.buscarNickName(nickName));
		request.getRequestDispatcher("/buscar.jsp").forward(request, response);
	}

}