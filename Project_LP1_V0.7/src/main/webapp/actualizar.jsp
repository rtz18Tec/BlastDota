<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es-PE">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Actualizar Jugador - BLAST Slam</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Rajdhani:wght@400;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --blast-yellow: #f8e71c;
            --neon-blue: #00f3ff;
            --bg-dark: #0b0c10;
            --bg-panel: #141416;
            --text-main: #ffffff;
            --input-bg: #0b0c10;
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

        /* Formulario Card */
        .card-custom {
            background-color: var(--bg-panel);
            border: 1px solid #333;
            border-top: 4px solid var(--neon-blue);
            box-shadow: 0 0 20px rgba(0, 243, 255, 0.1);
            border-radius: 0;
        }

        /* Inputs Personalizados */
        .form-label {
            color: var(--blast-yellow);
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.9rem;
            letter-spacing: 1px;
        }
        .form-control-dark, .form-select-dark {
            background-color: var(--input-bg);
            border: 1px solid #333;
            color: white;
            border-radius: 0;
            padding: 10px 15px;
        }
        .form-control-dark:focus, .form-select-dark:focus {
            background-color: var(--input-bg);
            border-color: var(--neon-blue);
            color: white;
            box-shadow: 0 0 10px rgba(0, 243, 255, 0.2);
        }
        .form-control-dark:disabled, .form-control-dark[readonly] {
            background-color: #1a1a1a;
            color: #666;
            border-color: #222;
            cursor: not-allowed;
        }

        /* Botones */
        .btn-blast {
            background-color: var(--blast-yellow);
            color: black;
            font-weight: bold;
            text-transform: uppercase;
            border: none;
            border-radius: 0;
            padding: 10px 30px;
            transition: 0.3s;
        }
        .btn-blast:hover {
            background-color: white;
            box-shadow: 0 0 15px var(--blast-yellow);
        }
        .btn-cancel {
            border: 1px solid #ff2a2a;
            color: #ff2a2a;
            text-transform: uppercase;
            font-weight: bold;
            border-radius: 0;
            padding: 10px 20px;
            transition: 0.3s;
            background: transparent;
        }
        .btn-cancel:hover {
            background-color: #ff2a2a;
            color: white;
            box-shadow: 0 0 10px #ff2a2a;
        }

        /* Botón Volver */
        .btn-back-nav {
            color: #ccc;
            text-decoration: none;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: 0.3s;
            border: 1px solid #333;
            padding: 8px 15px;
            background: rgba(255,255,255,0.05);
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
            <a class="navbar-brand" href="${pageContext.request.contextPath}/Inicio"><img src="${pageContext.request.contextPath}/assets/images/logo-blastslam.svg" 
				     alt="BLAST Slam Logo" 
				     height="45"
				     class="d-inline-block align-text-top"></a>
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


    <main class="container mt-5 mb-5">
        
        <div class="mb-3 animate__animated animate__fadeInLeft">
            <a href="${pageContext.request.contextPath}/Jugador/Buscar" class="btn-back-nav">
                <i class="fa-solid fa-arrow-left"></i> Volver al Roster
            </a>
        </div>

        <div class="row justify-content-center">
            <div class="col-lg-8">
                
                <div class="text-center mb-4 animate__animated animate__fadeInDown">
                    <h2 class="fw-bold text-uppercase text-white">Actualizar Datos de <span style="color:var(--neon-blue)">Pro-Player</span></h2>
                    <p class="text-secondary">Modifica la información del jugador seleccionado.</p>
                </div>

                <div class="card card-custom animate__animated animate__fadeInUp">
                    <div class="card-body p-5">
                        
                        <form method="post">
                            
                            <div class="mb-4">
                                <label class="form-label"><i class="fa-solid fa-hashtag"></i> ID</label>
                                <input type="number" class="form-control form-control-dark" name="numId" readonly 
                                       value="${atrJugadores.id}">
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6 mb-4">
                                    <label class="form-label"><i class="fa-solid fa-gamepad"></i> Nickname</label>
                                    <input type="text" class="form-control form-control-dark" name="txtNickName" required
                                           value="${atrJugadores.nickName}">
                                </div>
                                <div class="col-md-6 mb-4">
                                    <label class="form-label"><i class="fa-regular fa-id-card"></i> Nombre Real</label>
                                    <input type="text" class="form-control form-control-dark" name="txtNombre" required
                                           value="${atrJugadores.nombre}">
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-4">
                                    <label class="form-label"><i class="fa-regular fa-calendar"></i> Fecha de Nacimiento</label>
                                    <input type="date" class="form-control form-control-dark" name="txtFecha" required
                                           value="${atrJugadores.fechaNacimiento}">
                                </div>
                                <div class="col-md-6 mb-4">
                                    <label class="form-label"><i class="fa-solid fa-venus-mars"></i> Género</label>
                                    <select class="form-select form-select-dark" name="txtGenero" required>
                                        <option value="" disabled>-- Seleccione --</option>
                                        <option value="Masculino" ${atrJugadores.genero == 'Masculino' ? 'selected' : ''}>Masculino</option>
                                        <option value="Femenino" ${atrJugadores.genero == 'Femenino' ? 'selected' : ''}>Femenino</option>
                                        <option value="Otro" ${atrJugadores.genero == 'Otro' ? 'selected' : ''}>Otro</option>
                                    </select>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-4">
                                    <label class="form-label"><i class="fa-solid fa-shield-halved"></i> Equipo Actual</label>
                                    <select class="form-select form-select-dark" id="equipo" name="cmbEquipo" required>
                                        <option value="" disabled>-- Seleccione --</option>
            
                                        <c:forEach items="${listaEquipos}" var="equipo">
                                            <option value="${equipo.id}"
                                                ${equipo.id == atrJugadores.equipo.id ? "selected" : "" }>
                                                ${equipo.nombre}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="col-md-6 mb-4">
                                    <label class="form-label"><i class="fa-solid fa-earth-americas"></i> País</label>
                                    <input type="text" class="form-control form-control-dark" name="txtPais" required 
                                           value="${atrJugadores.pais}">
                                </div>
                            </div>

                            <div class="mb-4">
                                <label class="form-label"><i class="fa-solid fa-crosshairs"></i> Posición</label>
                                <input type="text" class="form-control form-control-dark" name="txtPosicion" required
                                       value="${atrJugadores.posicion}">
                            </div>

                            <div class="d-flex justify-content-center gap-3 mt-4">
                                <a href="${pageContext.request.contextPath}/Jugador/Buscar" class="btn btn-cancel">
                                    Cancelar
                                </a>
                                <button type="submit" class="btn btn-blast">
                                    <i class="fa-solid fa-rotate"></i> Actualizar
                                </button>
                            </div>

                        </form>
                    </div>
                </div>

            </div>
        </div>

    </main>

    <footer class="text-center text-muted border-top border-dark py-4 mt-5">
        <small>© 2025 BLAST SLAM | Sistema de Gestión</small>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <c:if test="${not empty atrMensaje}">
        <script>
            Swal.fire({
                title: "${atrTitulo}",
                text: "${atrMensaje}",
                icon: "${atrOk ? 'success' : 'error'}",
                background: '#1f2833',
                color: '#fff',
                confirmButtonColor: '#f8e71c',
                confirmButtonText: '<span style="color:black; font-weight:bold">ENTENDIDO</span>'
            });
        </script>
    </c:if>

</body>
</html>