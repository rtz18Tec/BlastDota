package app.controladores.equipo;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import app.data.EquipoDAO;
import app.modelos.Usuario;

/**
 * Servlet implementation class EquipoEliminarServlet
 */
@WebServlet("/Equipo/Eliminar")
public class EquipoEliminarServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		// 1. SEGURIDAD
	    Usuario u = (Usuario) request.getSession().getAttribute("usuario");
	    if (u == null || !u.getRoles().get(0).getNombre().equals("Administrador")) {
	        response.sendRedirect(request.getContextPath() + "/Jugador/Buscar");
	        return;
	    }
		
		int idE = Integer.parseInt(request.getParameter("id"));
		EquipoDAO equipoDAO = new EquipoDAO();
		boolean ok = equipoDAO.eliminar(idE);
		response.sendRedirect(request.getContextPath() + "/Equipo/Buscar?ok=" + ok);
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}

}
