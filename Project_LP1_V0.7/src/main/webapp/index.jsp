<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // EL GUARDIA DE SEGURIDAD
    // Si no existe la sesión "usuario", lo pateamos al Login
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect(request.getContextPath() + "/Login");
        return; // Importante para que no cargue el resto de la página
    }
%>
<!DOCTYPE html>
<html lang="es-PE">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inicio - BLAST Slam Tournament</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <link href="https://fonts.googleapis.com/css2?family=Rajdhani:wght@400;600;700&display=swap" rel="stylesheet">

    <style>
        /* --- ESTILOS BLAST SLAM DARK --- */
        :root {
            --blast-yellow: #f8e71c; /* Color típico de Blast */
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

        /* Navbar Glassmorphism */
        .navbar-custom {
            background: rgba(20, 20, 22, 0.95);
            border-bottom: 2px solid var(--blast-yellow);
        }
        .navbar-brand {
            font-weight: 800;
            color: var(--blast-yellow) !important;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-size: 1.5rem;
        }
        .nav-link {
            color: #ccc !important;
            font-weight: 600;
            text-transform: uppercase;
            transition: 0.3s;
        }
        .nav-link:hover, .nav-link.active {
            color: var(--blast-yellow) !important;
            text-shadow: 0 0 10px rgba(248, 231, 28, 0.5);
        }
        .dropdown-menu-dark {
            background-color: var(--bg-panel);
            border: 1px solid #333;
        }
        .dropdown-item:hover {
            background-color: #333;
            color: var(--blast-yellow);
        }

        /* Hero Section */
        .hero-section {
            /* IMAGEN DE FONDO: Puedes cambiar la URL por una local */
            background: linear-gradient(rgba(0,0,0,0.6), var(--bg-dark)), 
                        url('https://images.unsplash.com/photo-1542751371-adc38448a05e?q=80&w=2070&auto=format&fit=crop'); 
            background-size: cover;
            background-position: center;
            height: 50vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            position: relative;
        }
        .hero-title {
            font-size: 5rem;
            font-weight: 900;
            color: white;
            text-shadow: 4px 4px 0px #000;
            font-style: italic;
        }
        .hero-subtitle {
            color: var(--blast-yellow);
            font-size: 1.5rem;
            letter-spacing: 3px;
            text-transform: uppercase;
            margin-bottom: 20px;
        }

        /* Tarjetas Principales */
        .card-menu {
            background-color: var(--bg-panel);
            border: 1px solid #333;
            border-radius: 0; /* Bordes cuadrados estilo tech */
            transition: 0.3s;
            position: relative;
            overflow: hidden;
        }
        .card-menu::before {
            content: '';
            position: absolute;
            top: 0; left: 0; width: 4px; height: 100%;
            background-color: var(--blast-yellow);
        }
        .card-menu:hover {
            transform: translateY(-10px);
            box-shadow: 0 0 20px rgba(248, 231, 28, 0.2);
            border-color: var(--blast-yellow);
        }
        .card-icon {
            font-size: 3rem;
            margin-bottom: 15px;
            color: #555;
            transition: 0.3s;
        }
        .card-menu:hover .card-icon {
            color: var(--blast-yellow);
        }
        
        /* Botones */
        .btn-blast {
            background-color: transparent;
            border: 2px solid var(--blast-yellow);
            color: var(--blast-yellow);
            font-weight: bold;
            text-transform: uppercase;
            border-radius: 0;
            transition: 0.3s;
        }
        .btn-blast:hover {
            background-color: var(--blast-yellow);
            color: black;
            box-shadow: 0 0 15px var(--blast-yellow);
        }
        
        /* Widget Live (Decorativo) */
        .live-widget {
            background: #1a1a1a;
            border: 1px solid #333;
            margin-top: -40px;
            padding: 15px;
            position: relative;
            z-index: 10;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
        }
    </style>
</head>

<body>

    <nav class="navbar navbar-expand-lg navbar-dark navbar-custom sticky-top">
        <div class="container-fluid">

            <a class="navbar-brand" href="${pageContext.request.contextPath}/Inicio">
                <img src="${pageContext.request.contextPath}/assets/images/logo-blastslam.svg" 
				     alt="BLAST Slam Logo" 
				     height="45"
				     class="d-inline-block align-text-top">
            </a>

            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="${pageContext.request.contextPath}/Inicio">Inicio</a>
                    </li>

                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                            Jugadores
                        </a>
                        <ul class="dropdown-menu dropdown-menu-dark">
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/Jugador/Registrar"><i class="fa-solid fa-plus text-secondary"></i> Agregar</a></li>
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/Jugador/Buscar"><i class="fa-solid fa-table text-secondary"></i> Ver tabla</a></li>
                        </ul>
                    </li>

                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                            Equipos
                        </a>
                        <ul class="dropdown-menu dropdown-menu-dark">
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/Equipo/Registrar"><i class="fa-solid fa-plus text-secondary"></i> Agregar</a></li>
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/Equipo/Buscar"><i class="fa-solid fa-table text-secondary"></i> Ver tabla</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <header class="hero-section">
        <div class="container animate__animated animate__fadeIn">
            <h2 class="hero-subtitle">Official Tournament Manager</h2>
            <h1 class="hero-title">BLAST SLAM <span style="color:var(--blast-yellow)">2025</span></h1>
        </div>
    </header>

    <main class="container mb-5">

        <div class="text-center mb-5">
            <h3 class="fw-bold text-uppercase" style="letter-spacing: 2px;">Panel de Control</h3>
            <p class="text-secondary">Selecciona una categoría para gestionar la base de datos</p>
        </div>

        <div class="row justify-content-center">
            
            <div class="col-md-5 mb-4">
                <div class="card card-menu h-100 p-4 text-center">
                    <div class="card-body">
                        <i class="fa-solid fa-shield-halved card-icon"></i>
                        <h3 class="fw-bold text-white">EQUIPOS</h3>
                        <p class="text-muted mb-4">Gestión de organizaciones, logos y estadísticas grupales.</p>
                        
                        <div class="d-grid gap-2">
                            <a href="${pageContext.request.contextPath}/Equipo/Buscar" class="btn btn-blast">
                                <i class="fa-solid fa-list"></i> Ver Tabla
                            </a>
                            <a href="${pageContext.request.contextPath}/Equipo/Registrar" class="btn btn-outline-secondary btn-sm text-white border-0">
                                + Agregar Nuevo
                            </a>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-5 mb-4">
                <div class="card card-menu h-100 p-4 text-center">
                    <div class="card-body">
                        <i class="fa-solid fa-users-gear card-icon"></i>
                        <h3 class="fw-bold text-white">JUGADORES</h3>
                        <p class="text-muted mb-4">Administración de pro-players, roles y asignación de equipos.</p>
                        
                        <div class="d-grid gap-2">
                            <a href="${pageContext.request.contextPath}/Jugador/Buscar" class="btn btn-blast">
                                <i class="fa-solid fa-list"></i> Ver Tabla
                            </a>
                            <a href="${pageContext.request.contextPath}/Jugador/Registrar" class="btn btn-outline-secondary btn-sm text-white border-0">
                                + Agregar Nuevo
                            </a>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </main>

    <footer class="text-center py-4 text-muted border-top border-dark mt-5">
        <small>© 2025 BLAST SLAM | Sistema de Gestión del Torneo</small>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>