package app.controladores.equipo;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import app.data.EquipoDAO;

@WebServlet("/Equipo/Buscar")
public class EquipoBuscarServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
	        throws ServletException, IOException {
		
		request.setAttribute("ok", request.getParameter("ok"));
		EquipoDAO equipoDAO = new EquipoDAO();
		request.setAttribute("atrEquipo", equipoDAO.obtenerTodo());
		
		request.getRequestDispatcher("/equipoBuscar.jsp")
		       .forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
	        throws ServletException, IOException {
	    
		String nombre = request.getParameter("txtNombre");
		EquipoDAO equipoDAO = new EquipoDAO();
		request.setAttribute("atrEquipo", equipoDAO.buscarNombre(nombre));
		
		request.getRequestDispatcher("/equipoBuscar.jsp")
		       .forward(request, response);
	}
}
