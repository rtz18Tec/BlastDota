<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Detalle del Equipo - BLAST Slam</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Rajdhani:wght@400;600;700&display=swap" rel="stylesheet">

    <style>
        /* --- ESTILOS GENERALES (Mismos que el resto del proyecto) --- */
        :root {
            --blast-yellow: #f8e71c;
            --neon-blue: #00f3ff;
            --bg-dark: #0b0c10;
            --bg-panel: #141416;
            --text-main: #ffffff;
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

        /* --- PERFIL DEL EQUIPO (HEADER) --- */
        .team-header {
            background: linear-gradient(to bottom, #1a1a1d, var(--bg-dark));
            padding: 60px 0 40px;
            border-bottom: 1px solid #333;
            text-align: center;
        }
        
        .team-logo-large {
            width: 150px;
            height: 150px;
            object-fit: contain;
            filter: drop-shadow(0 0 20px rgba(248, 231, 28, 0.3));
            margin-bottom: 20px;
            transition: 0.3s;
        }
        .team-logo-large:hover {
            transform: scale(1.05);
            filter: drop-shadow(0 0 30px var(--blast-yellow));
        }

        .team-name {
            font-size: 3.5rem;
            font-weight: 800;
            color: white;
            text-transform: uppercase;
            text-shadow: 0 0 10px rgba(0,0,0,0.8);
            margin: 0;
        }

        .team-server {
            color: var(--neon-blue);
            font-size: 1.2rem;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-top: 10px;
        }

        /* --- TABLA ROSTER --- */
        .roster-card {
            background-color: var(--bg-panel);
            border: 1px solid #333;
            border-top: 4px solid var(--neon-blue);
            box-shadow: 0 0 30px rgba(0,0,0,0.5);
            margin-top: -30px; /* Efecto flotante sobre el header */
        }

        .table-roster thead th {
            background-color: #000;
            color: var(--blast-yellow);
            border: none;
            padding: 15px;
            text-transform: uppercase;
        }
        
        .table-roster tbody td {
            background-color: transparent;
            color: #ccc;
            border-bottom: 1px solid #222;
            padding: 15px;
            vertical-align: middle;
            font-size: 1.1rem;
        }
        
        .role-badge {
            background-color: rgba(0, 243, 255, 0.1);
            color: var(--neon-blue);
            padding: 5px 10px;
            font-size: 0.8rem;
            font-weight: bold;
            border: 1px solid rgba(0, 243, 255, 0.3);
            display: inline-block;
            min-width: 80px;
        }

        .btn-back {
            border: 1px solid #444;
            color: #aaa;
            padding: 10px 30px;
            text-transform: uppercase;
            font-weight: 600;
            text-decoration: none;
            transition: 0.3s;
            display: inline-flex;
            align-items: center;
            gap: 10px;
        }
        .btn-back:hover {
            background-color: var(--blast-yellow);
            color: black;
            border-color: var(--blast-yellow);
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

    <header class="team-header animate__animated animate__fadeIn">
        <div class="container">
            <img src="${pageContext.request.contextPath}/Equipo/Imagen?id=${atrEquipo.id}" 
                 class="team-logo-large" 
                 alt="Logo ${atrEquipo.nombre}"
                 onerror="this.src='https://via.placeholder.com/150/000000/FFFFFF/?text=NO+LOGO'">
            
            <h1 class="team-name">${atrEquipo.nombre}</h1>
            
            <div class="team-server">
                <i class="fa-solid fa-server"></i> ${atrEquipo.servidor}
            </div>
        </div>
    </header>

    <main class="container mb-5">
        <div class="row justify-content-center">
            <div class="col-lg-10">
                
                <div class="roster-card p-4 animate__animated animate__fadeInUp">
                    <h3 class="fw-bold text-white mb-4 text-uppercase border-bottom border-secondary pb-2">
                        <i class="fa-solid fa-users"></i> Alineación Activa (Roster)
                    </h3>

                    <div class="table-responsive">
                        <table class="table table-roster text-center">
                            <thead>
                                <tr>
                                    <th>Posición</th>
                                    <th>Nickname</th>
                                    <th>Nombre Real</th>
                                    <th>País</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty atrRoster}">
                                        <c:forEach items="${atrRoster}" var="j">
                                            <tr>
                                                <td>
                                                    <span class="role-badge">${j.posicion}</span>
                                                </td>
                                                <td class="fw-bold text-warning" style="font-size: 1.2rem;">
                                                    ${j.nickName}
                                                </td>
                                                <td class="text-white-50">
                                                    ${j.nombre}
                                                </td>
                                                <td>
                                                    <i class="fa-solid fa-earth-americas text-secondary"></i> ${j.pais}
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="4" class="text-center py-4 text-muted">
                                                <i class="fa-solid fa-user-slash fa-2x mb-3"></i><br>
                                                Este equipo aún no tiene jugadores registrados.
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>

                    <div class="text-center mt-4">
                        <a href="${pageContext.request.contextPath}/Equipo/Buscar" class="btn-back">
                            <i class="fa-solid fa-arrow-left"></i> Volver al Directorio
                        </a>
                    </div>

                </div>

            </div>
        </div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>