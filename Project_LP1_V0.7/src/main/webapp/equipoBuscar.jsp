<%@page import="app.modelos.Equipo"%>
<%@page import="java.util.List"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    @SuppressWarnings("unchecked")
    List<Equipo> listaEquipos = (List<Equipo>) request.getAttribute("atrEquipo");
%>
<!DOCTYPE html>
<html lang="es-PE">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Equipos - BLAST Slam</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Rajdhani:wght@400;600;700&display=swap" rel="stylesheet">

    <style>
        /* --- ESTILOS BLAST SLAM DARK --- */
        :root {
            --blast-yellow: #f8e71c;
            --neon-blue: #00f3ff;
            --bg-dark: #0b0c10;
            --bg-panel: #141416;
            --text-main: #ffffff;
            --danger-red: #ff2a2a;
        }

        body {
            background-color: var(--bg-dark);
            color: var(--text-main);
            font-family: 'Rajdhani', sans-serif;
        }

        /* Navbar */
        .navbar-custom {
            background: rgba(20, 20, 22, 0.95);
            border-bottom: 2px solid var(--blast-yellow);
        }
        .navbar-brand { font-weight: 800; color: var(--blast-yellow) !important; text-transform: uppercase; }
        .nav-link { color: #ccc !important; font-weight: 600; text-transform: uppercase; transition: 0.3s; }
        .nav-link:hover, .nav-link.active { color: var(--blast-yellow) !important; text-shadow: 0 0 10px rgba(248, 231, 28, 0.5); }
        .dropdown-menu-dark { background-color: var(--bg-panel); border: 1px solid #333; }
        .dropdown-item:hover { background-color: #333; color: var(--blast-yellow); }

        /* Search Panel */
        .search-panel {
            background-color: var(--bg-panel);
            border-left: 4px solid var(--blast-yellow);
            padding: 20px;
            margin-bottom: 30px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }
        .form-control-dark {
            background-color: #0b0c10;
            border: 1px solid #333;
            color: white;
            border-radius: 0;
        }
        .form-control-dark:focus {
            background-color: #0b0c10;
            border-color: var(--blast-yellow);
            color: white;
            box-shadow: 0 0 10px rgba(248, 231, 28, 0.2);
        }
        
        .btn-blast {
            background-color: var(--blast-yellow);
            color: black;
            font-weight: bold;
            text-transform: uppercase;
            border: none;
            border-radius: 0;
            transition: 0.3s;
        }
        .btn-blast:hover { background-color: white; box-shadow: 0 0 15px white; }

        /* Tabla */
        .table-container {
            background-color: var(--bg-panel);
            border: 1px solid #333;
            position: relative;
        }
        .table-dark-custom {
            background-color: var(--bg-panel);
            color: #ccc;
            margin-bottom: 0;
        }
        .table-dark-custom thead {
            background-color: black;
            border-bottom: 2px solid var(--neon-blue);
        }
        .table-dark-custom th {
            color: var(--neon-blue);
            text-transform: uppercase;
            letter-spacing: 1px;
            font-weight: 700;
            background-color: rgba(0, 243, 255, 0.05);
            border: none;
            padding: 15px;
            vertical-align: middle; /* Centrado vertical títulos */
        }
        
        /* CORRECCIÓN DE CELDAS (Alineación y Color) */
        .table-dark-custom td {
            background-color: transparent;
            border-bottom: 1px solid #222;
            padding: 15px;
            vertical-align: middle !important; /* IMPORTANTE: Centra todo verticalmente */
            color: white; /* Asegura que el texto sea blanco */
        }
        .table-dark-custom tbody tr { transition: 0.2s; }
        .table-dark-custom tbody tr:hover { background-color: rgba(248, 231, 28, 0.05); }

        /* Botones de Acción */
        .btn-action {
            width: 35px; height: 35px; display: inline-flex; align-items: center; justify-content: center; border-radius: 50%; transition: 0.3s; border: 1px solid transparent; text-decoration: none;
        }
        .btn-edit { background: rgba(255, 193, 7, 0.1); color: #ffc107; }
        .btn-edit:hover { background: #ffc107; color: black; box-shadow: 0 0 10px #ffc107; }
        
        .btn-detail { background: rgba(13, 202, 240, 0.1); color: #0dcaf0; }
        .btn-detail:hover { background: #0dcaf0; color: black; box-shadow: 0 0 10px #0dcaf0; }

        .btn-delete { background: rgba(255, 42, 42, 0.1); color: var(--danger-red); }
        .btn-delete:hover { background: var(--danger-red); color: white; box-shadow: 0 0 10px var(--danger-red); }

        /* --- CORRECCIÓN LOGO (Centrado y Ajuste) --- */
        .team-logo-container {
            width: 60px;  /* Ancho fijo para la celda */
            height: 60px; /* Alto fijo */
            display: flex; /* Flexbox para centrar la imagen */
            align-items: center; 
            justify-content: center;
            margin: 0 auto;
            overflow: hidden; /* Evita que se salga */
        }
        
        .team-logo {
            max-width: 100%;
            max-height: 100%;
            width: auto;
            height: auto;
            object-fit: contain; /* Ajusta sin recortar */
            display: block;
        }

        /* Estilo para País/Servidor */
        .pais-icon {
            color: var(--neon-blue); /* Icono azul neón */
            margin-right: 8px;
            font-size: 1.1rem;
        }
        .pais-text {
            color: white; /* Texto blanco brillante */
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

    </style>
</head>

<body>

    <nav class="navbar navbar-expand-lg navbar-dark navbar-custom sticky-top">
        <div class="container-fluid">
            <a class="navbar-brand p-0" href="${pageContext.request.contextPath}/Inicio">
                <img src="${pageContext.request.contextPath}/assets/images/logo-blastslam.svg" alt="BLAST" height="45" class="d-inline-block align-text-top">
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/Inicio">Inicio</a></li>
                    
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">Jugadores</a>
                        <ul class="dropdown-menu dropdown-menu-dark">
                            <c:if test="${sessionScope.usuario.roles[0].nombre == 'Administrador'}">
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/Jugador/Registrar">Agregar</a></li>
                            </c:if>
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/Jugador/Buscar">Ver tabla</a></li>
                        </ul>
                    </li>

                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle active" href="#" data-bs-toggle="dropdown">Equipos</a>
                        <ul class="dropdown-menu dropdown-menu-dark">
                            <c:if test="${sessionScope.usuario.roles[0].nombre == 'Administrador'}">
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/Equipo/Registrar">Agregar</a></li>
                            </c:if>
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/Equipo/Buscar">Ver tabla</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>


    <main class="container mt-5">

        <div class="d-flex justify-content-between align-items-center mb-4 animate__animated animate__fadeInDown">
            <div>
                <h2 class="fw-bold text-uppercase mb-0">Directorio de Equipos</h2>
                <small class="text-secondary">Organizaciones profesionales registradas</small>
            </div>
            
            <div class="d-flex gap-2">
                <a href="${pageContext.request.contextPath}/Equipo/Buscar" class="btn btn-outline-light btn-sm">Ver todo</a>
                
                <c:if test="${sessionScope.usuario.roles[0].nombre == 'Administrador'}">
                    <a href="${pageContext.request.contextPath}/Equipo/Registrar" class="btn btn-outline-light btn-sm"><i class="fa-solid fa-plus"></i> Nuevo Equipo</a>
                </c:if>
            </div>
        </div>

        <div class="search-panel animate__animated animate__fadeInLeft">
            <h5 class="fw-bold text-white mb-3"><i class="fa-solid fa-magnifying-glass text-warning"></i> Filtrar Equipos</h5>
            <form method="POST" action="${pageContext.request.contextPath}/Equipo/Buscar">
                <div class="row g-3 align-items-end">
                    <div class="col-md-10">
                        <label class="text-muted small mb-1">Buscar por Nombre de Equipo</label>
                        <input type="text" class="form-control form-control-dark" name="txtNombre" placeholder="Ej: Team Liquid, OG, PSG.LGD..." required>
                    </div>
                    <div class="col-md-2 d-grid">
                        <button class="btn btn-blast">BUSCAR</button>
                    </div>
                </div>
            </form>
        </div>

        <div class="table-container shadow animate__animated animate__fadeInUp">
            <div class="table-responsive">
                <table class="table table-dark-custom text-center">
                    <thead>
                        <tr>
                            <th width="5%">ID</th>
                            <th width="10%">LOGO</th>
                            <th width="35%">NOMBRE</th>
                            <th width="20%">SERVIDOR / REGIÓN</th> 
                            <th width="30%">ACCIONES</th>
                        </tr>
                    </thead>
                    <tbody>
                    <% if (listaEquipos != null && !listaEquipos.isEmpty()) {
                        for (Equipo e : listaEquipos) { %>
                        <tr>
                            <td class="fw-bold text-secondary">#<%= e.getId() %></td>
                            
                            <td>
                                <div class="team-logo-container">
                                    <img src="${pageContext.request.contextPath}/Equipo/Imagen?id=<%= e.getId() %>" 
                                         class="team-logo" 
                                         alt="Logo"
                                         onerror="this.style.display='none'"> 
                                </div>
                            </td>

                            <td class="fw-bold text-warning text-uppercase" style="font-size: 1.1rem;">
                                <%= e.getNombre() %>
                            </td>
                            
                            <td>
                                <i class="fa-solid fa-server pais-icon"></i>
                                <span class="pais-text"><%= e.getServidor() %></span>
                            </td>

                            <td>
                                <c:if test="${sessionScope.usuario.roles[0].nombre == 'Administrador'}">
                                    <a href="${pageContext.request.contextPath}/Equipo/Editar?id=<%= e.getId() %>" 
                                       class="btn-action btn-edit" title="Editar">
                                        <i class="fa-solid fa-pen"></i>
                                    </a>
                                </c:if>
                            
                                <a href="${pageContext.request.contextPath}/Equipo/Detalle?id=<%= e.getId() %>" 
                                   class="btn-action btn-detail" title="Detalle">
                                    <i class="fa-solid fa-eye"></i>
                                </a>
                            
                                <c:if test="${sessionScope.usuario.roles[0].nombre == 'Administrador'}">
                                    <a href="${pageContext.request.contextPath}/Equipo/Eliminar?id=<%= e.getId() %>" 
                                       class="btn-action btn-delete" 
                                       onclick="confirmarEliminar(event, this.href)" title="Eliminar">
                                        <i class="fa-solid fa-trash"></i>
                                    </a>
                                </c:if>
                            </td>
                        </tr>
                    <% } 
                       } else { %>
                        <tr>
                            <td colspan="5" class="text-center py-5 text-muted">
                                <i class="fa-solid fa-shield-halved fa-2x mb-3"></i><br>
                                No hay equipos registrados en el sistema.
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        function confirmarEliminar(event, url) {
            event.preventDefault();
            Swal.fire({
                title: "¿Eliminar Equipo?",
                text: "Esto podría afectar a los jugadores asociados.",
                icon: "warning",
                showCancelButton: true,
                background: '#0b0c10',
                color: '#fff',
                confirmButtonColor: '#ff2a2a',
                cancelButtonColor: '#6c757d',
                confirmButtonText: "Sí, eliminar",
                cancelButtonText: "Cancelar"
            }).then(result => {
                if (result.isConfirmed) window.location.href = url;
            });
        }
    </script>

</body>
</html>