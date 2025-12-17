package app.controladores.equipo;

import java.io.IOException; 
import java.io.InputStream; // <--- IMPORTANTE
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig; // <--- IMPORTANTE
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part; // <--- IMPORTANTE

import app.data.EquipoDAO;
import app.modelos.Equipo;
import app.modelos.Usuario;

@WebServlet("/Equipo/Registrar")
@MultipartConfig // <--- ¡ESTA ANOTACIÓN ES OBLIGATORIA PARA SUBIR ARCHIVOS!
public class EquipoRegistraServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
		
	// MOSTRAR FORMULARIO
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
				Usuario u = (Usuario) request.getSession().getAttribute("usuario");
				if (u == null || !u.getRoles().get(0).getNombre().equals("Administrador")) {
				    response.sendRedirect(request.getContextPath() + "/Equipo/Buscar");
				    return;
				}
		
		request.getRequestDispatcher("/equipoRegistrar.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
				Usuario u = (Usuario) request.getSession().getAttribute("usuario");
				if (u == null || !u.getRoles().get(0).getNombre().equals("Administrador")) {
				    response.sendRedirect(request.getContextPath() + "/Equipo/Buscar");
				    return;
				}

		String nombre = request.getParameter("txtNombre");
		String servidor = request.getParameter("txtServidor");
		Part filePart = request.getPart("fileFoto"); 
		InputStream inputStream = null;
		
		if (filePart != null && filePart.getSize() > 0) {
			inputStream = filePart.getInputStream();
		}


		Equipo equipo = new Equipo(0, nombre, servidor);
		equipo.setFoto(inputStream); 


		EquipoDAO equipoDAO = new EquipoDAO();
		int nuevoID = equipoDAO.registrar(equipo);


		if (nuevoID > 0) {
			request.setAttribute("ok", true);
		} else {
			request.setAttribute("ok", false);
		}

		request.getRequestDispatcher("/equipoRegistrar.jsp").forward(request, response);
	}
}