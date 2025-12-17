package app.controladores.equipo;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import app.data.EquipoDAO;

@WebServlet("/Equipo/Imagen")
public class EquipoImagenServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
	EquipoDAO equipoDAO = new EquipoDAO();

	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		
		int id = Integer.parseInt(request.getParameter("id"));
		
		equipoDAO.listarImg(id, response);
	}
}