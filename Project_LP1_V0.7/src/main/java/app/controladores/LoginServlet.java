package app.controladores;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import app.data.UsuarioDAO;
import app.modelos.Usuario;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/Login")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.getRequestDispatcher("/login.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String nombreUser = request.getParameter("txtCorreo");
		String claveUser = request.getParameter("txtClave");

		UsuarioDAO usuarioDAO = new UsuarioDAO();
		Usuario usuario = usuarioDAO.validar(nombreUser, claveUser);
		if (usuario != null) {
	        HttpSession sesion = request.getSession(true);
	        sesion.setAttribute("usuario", usuario);
	        
	        response.sendRedirect(request.getContextPath() + "/Inicio");
	        
	        return; 
	    }

	    request.setAttribute("error", "Usuario o clave incorrectos");
	    request.getRequestDispatcher("/login.jsp").forward(request, response);
	}
}
