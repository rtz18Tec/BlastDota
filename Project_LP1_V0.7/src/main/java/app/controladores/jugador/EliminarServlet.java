package app.controladores.jugador;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import app.data.JugadorDAO;
import app.modelos.Usuario;

/**
 * Servlet implementation class EliminarServlet
 */
@WebServlet("/Jugador/Eliminar")
public class EliminarServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		//SEGURIDAD
	    Usuario u = (Usuario) request.getSession().getAttribute("usuario");
	    if (u == null || !u.getRoles().get(0).getNombre().equals("Administrador")) {
	        response.sendRedirect(request.getContextPath() + "/Jugador/Buscar");
	        return;
	    }
		
		int idE = Integer.parseInt(request.getParameter("id"));
		JugadorDAO jugadorDAO = new JugadorDAO();
		boolean ok = jugadorDAO.eliminar(idE);
		response.sendRedirect(request.getContextPath() + "/Jugador/Buscar?ok=" + ok);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}

}