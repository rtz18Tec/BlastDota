package app.controladores.equipo;

import java.io.IOException;

import java.io.InputStream; // Importante
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig; // Importante
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part; // Importante

import app.data.EquipoDAO;
import app.modelos.Equipo;
import app.modelos.Usuario;

@WebServlet("/Equipo/Editar")
@MultipartConfig // <--- NO OLVIDAR ESTA LÍNEA
public class EquipoEditarServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private EquipoDAO equipoDAO = new EquipoDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    	// --- BLOQUE DE SEGURIDAD 
    	Usuario u = (Usuario) request.getSession().getAttribute("usuario");
    	if (u == null || !u.getRoles().get(0).getNombre().equals("Administrador")) {
    	    response.sendRedirect(request.getContextPath() + "/Equipo/Buscar");
    	    return; 
    	}

        int idBuscar = Integer.parseInt(request.getParameter("id"));
        Equipo equipo = equipoDAO.buscarId(idBuscar);
        request.setAttribute("atrEquipo", equipo);
        request.getRequestDispatcher("/equipoActualizar.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    	// --- BLOQUE DE SEGURIDAD NIVEL EXPERTO ---
    	Usuario u = (Usuario) request.getSession().getAttribute("usuario");
    	if (u == null || !u.getRoles().get(0).getNombre().equals("Administrador")) {

    	    response.sendRedirect(request.getContextPath() + "/Equipo/Buscar");
    	    return; 
    	}

        int id = Integer.parseInt(request.getParameter("numId"));
        String nombre = request.getParameter("txtNombre");
        String servidor = request.getParameter("txtServidor");
        
        Part filePart = request.getPart("fileFoto");
        InputStream inputStream = null;
        
        if (filePart != null && filePart.getSize() > 0) {
            inputStream = filePart.getInputStream();
        }

        Equipo equipo = new Equipo(id, nombre, servidor);
        equipo.setFoto(inputStream);

        boolean actualizado = equipoDAO.actualizar(equipo);

        if (actualizado) {
            request.setAttribute("atrTitulo", "¡Actualizado!");
            request.setAttribute("atrMensaje", "El equipo se actualizó correctamente.");
            request.setAttribute("atrOk", true);
        } else {
            request.setAttribute("atrTitulo", "Error");
            request.setAttribute("atrMensaje", "No se pudo actualizar el equipo.");
            request.setAttribute("atrOk", false);
        }

        request.setAttribute("atrEquipo", equipo); 

        request.getRequestDispatcher("/equipoActualizar.jsp").forward(request, response);
    }
}