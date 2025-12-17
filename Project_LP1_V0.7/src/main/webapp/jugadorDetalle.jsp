<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> <!DOCTYPE html>
<html lang="es-PE">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Perfil de ${atrJugador.nickName} - BLAST Slam</title>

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
        }

        body {
            background-color: var(--bg-dark);
            color: var(--text-main);
            font-family: 'Rajdhani', sans-serif;
            overflow-x: hidden;
        }

        /* Navbar */
        .navbar-custom { background: rgba(20, 20, 22, 0.95); border-bottom: 2px solid var(--blast-yellow); }
        .navbar-brand { font-weight: 800; color: var(--blast-yellow) !important; text-transform: uppercase; }
        .nav-link { color: #ccc !important; font-weight: 600; text-transform: uppercase; transition: 0.3s; }
        .nav-link:hover, .nav-link.active { color: var(--blast-yellow) !important; text-shadow: 0 0 10px rgba(248, 231, 28, 0.5); }
        .dropdown-menu-dark { background-color: var(--bg-panel); border: 1px solid #333; }
        .dropdown-item:hover { background-color: #333; color: var(--blast-yellow); }

        /* PERFIL HERO SECTION */
        .profile-header {
            background: linear-gradient(180deg, rgba(20,20,22,0) 0%, rgba(20,20,22,1) 100%), 
                        url('https://wallpapers.com/images/hd/esports-background-1920-x-1080-87h2828551351174.jpg');
            background-size: cover;
            background-position: center;
            padding: 80px 0 40px;
            text-align: center;
            border-bottom: 2px solid var(--blast-yellow);
        }

        /* EL ICONO DE PERFIL (Avatar) */
        .profile-avatar-container {
            margin-bottom: 20px;
            display: inline-block;
            border-radius: 50%;
            background: #1a1a1a; /* Fondo gris oscuro detrás del icono */
            padding: 10px;
            box-shadow: 0 0 30px rgba(0, 243, 255, 0.3);
            border: 3px solid var(--neon-blue);
        }
        
        /* Icono FontAwesome Gigante */
        .avatar-icon {
            color: #888; /* Gris clásico de "sin foto" */
            background-color: transparent;
        }

        .player-nick {
            font-size: 4rem;
            font-weight: 800;
            text-transform: uppercase;
            color: white;
            text-shadow: 0 0 15px rgba(0,0,0,0.8);
            margin: 0;
        }

        .player-realname {
            font-size: 1.5rem;
            color: #ccc;
            margin-bottom: 10px;
        }

        /* DATOS EN GRID */
        .stats-grid {
            margin-top: -30px;
            background-color: var(--bg-panel);
            border: 1px solid #333;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
            padding: 30px;
            position: relative;
            z-index: 10;
        }

        .stat-item {
            border-left: 3px solid var(--blast-yellow);
            padding-left: 15px;
            margin-bottom: 20px;
        }
        
        .stat-label {
            display: block;
            color: var(--blast-yellow);
            font-size: 0.85rem;
            text-transform: uppercase;
            font-weight: 600;
            letter-spacing: 1px;
        }
        
        .stat-value {
            font-size: 1.3rem;
            font-weight: bold;
            color: white;
        }

        .btn-back-nav {
            color: #ccc;
            text-decoration: none;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: 0.3s;
            border: 1px solid #333;
            padding: 10px 20px;
            background: rgba(255,255,255,0.05);
            margin-top: 30px;
        }
        .btn-back-nav:hover {
            color: var(--blast-yellow);
            border-color: var(--blast-yellow);
            background: rgba(248, 231, 28, 0.1);
        }

    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark navbar-custom sticky-top">
        <div class="container-fluid">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/Inicio">
                <img src="${pageContext.request.contextPath}/assets/images/logo-blastslam.svg" alt="BLAST" height="45" class="d-inline-block align-text-top">
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/Inicio">Inicio</a></li>
                    
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle active" href="#" data-bs-toggle="dropdown">Jugadores</a>
                        <ul class="dropdown-menu dropdown-menu-dark">
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/Jugador/Registrar">Agregar</a></li>
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/Jugador/Buscar">Ver tabla</a></li>
                        </ul>
                    </li>

                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">Equipos</a>
                        <ul class="dropdown-menu dropdown-menu-dark">
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/Equipo/Registrar">Agregar</a></li>
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/Equipo/Buscar">Ver tabla</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <header class="profile-header animate__animated animate__fadeIn">
        <div class="container">
            
            <div class="profile-avatar-container animate__animated animate__zoomIn">
                <i class="fa-solid fa-circle-user fa-8x avatar-icon"></i>
            </div>

            <h1 class="player-nick">${atrJugador.nickName}</h1>
            <p class="player-realname">${atrJugador.nombre}</p>
            
            <span class="badge bg-dark border border-info text-info p-2 fs-6">
                ID: #${atrJugador.id}
            </span>
        </div>
    </header>

    <main class="container mb-5">
        <div class="row justify-content-center">
            <div class="col-lg-10">
                
                <div class="stats-grid animate__animated animate__fadeInUp">
                    <div class="row">
                        <div class="col-md-4">
                            <div class="stat-item">
                                <span class="stat-label">Equipo Actual</span>
                                <div class="stat-value d-flex align-items-center gap-2 mt-1">
                                    <c:choose>
                                        <c:when test="${atrJugador.equipo.id > 0}">
                                            <img src="${pageContext.request.contextPath}/Equipo/Imagen?id=${atrJugador.equipo.id}" 
                                                 width="30" height="30" style="object-fit:contain;">
                                            ${atrJugador.equipo.nombre}
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-muted">Agente Libre</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                            
                            <div class="stat-item">
                                <span class="stat-label">País de Origen</span>
                                <span class="stat-value"><i class="fa-solid fa-flag"></i> ${atrJugador.pais}</span>
                            </div>
                        </div>

                        <div class="col-md-4">
                            <div class="stat-item">
                                <span class="stat-label">Rol / Posición</span>
                                <span class="stat-value text-info">${atrJugador.posicion}</span>
                            </div>

                            <div class="stat-item">
                                <span class="stat-label">Género</span>
                                <span class="stat-value">
                                    <c:choose>
                                        <c:when test="${atrJugador.genero == 'Masculino'}"><i class="fa-solid fa-mars text-primary"></i> Masculino</c:when>
                                        <c:when test="${atrJugador.genero == 'Femenino'}"><i class="fa-solid fa-venus text-danger"></i> Femenino</c:when>
                                        <c:otherwise><i class="fa-solid fa-genderless"></i> ${atrJugador.genero}</c:otherwise>
                                    </c:choose>
                                </span>
                            </div>
                        </div>

                        <div class="col-md-4">
                            <div class="stat-item">
                                <span class="stat-label">Fecha de Nacimiento</span>
                                <span class="stat-value">
                                    <i class="fa-regular fa-calendar"></i> 
                                    <fmt:formatDate value="${atrJugador.fechaNacimiento}" pattern="dd 'de' MMMM, yyyy" />
                                </span>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="text-center">
                    <a href="${pageContext.request.contextPath}/Jugador/Buscar" class="btn-back-nav">
                        <i class="fa-solid fa-arrow-left"></i> Volver al Roster
                    </a>
                </div>

            </div>
        </div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>