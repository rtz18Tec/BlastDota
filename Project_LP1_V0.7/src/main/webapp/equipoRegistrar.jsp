<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrar Equipo - BLAST Slam</title>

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
        }

        /* Navbar Glassmorphism */
        .navbar-custom {
            background: rgba(20, 20, 22, 0.95);
            border-bottom: 2px solid var(--blast-yellow);
        }
        
        .nav-link { color: #ccc !important; font-weight: 600; text-transform: uppercase; transition: 0.3s; }
        .nav-link:hover, .nav-link.active { color: var(--blast-yellow) !important; text-shadow: 0 0 10px rgba(248, 231, 28, 0.5); }
        .dropdown-menu-dark { background-color: var(--bg-panel); border: 1px solid #333; }
        .dropdown-item:hover { background-color: #333; color: var(--blast-yellow); }

        /* Card de Registro */
        .card-registration {
            background-color: var(--bg-panel);
            border: 1px solid #333;
            border-top: 4px solid var(--neon-blue);
            padding: 2.5rem;
            box-shadow: 0 0 20px rgba(0, 243, 255, 0.05);
        }

        /* Inputs Oscuros */
        .form-label { color: var(--neon-blue); font-weight: 600; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 0.5rem; }
        .form-control-dark {
            background-color: #0b0c10;
            border: 1px solid #333;
            color: white;
            border-radius: 0;
            padding: 12px 15px;
            font-size: 1.1rem;
        }
        .form-control-dark:focus {
            background-color: #0b0c10;
            border-color: var(--blast-yellow);
            color: white;
            box-shadow: 0 0 15px rgba(248, 231, 28, 0.2);
        }
        
        /* INPUT FILE PERSONALIZADO */
        .form-control-file {
            background-color: #0b0c10;
            border: 1px dashed #444; 
            color: #888;
            padding: 10px;
            cursor: pointer;
            transition: 0.3s;
        }
        .form-control-file:hover {
            border-color: var(--blast-yellow);
            color: white;
        }
        input[type="file"]::file-selector-button {
            background-color: #333;
            color: white;
            border: none;
            padding: 5px 15px;
            margin-right: 15px;
            font-family: 'Rajdhani', sans-serif;
            text-transform: uppercase;
            font-weight: 700;
            cursor: pointer;
            transition: 0.2s;
        }
        input[type="file"]::file-selector-button:hover {
            background-color: var(--blast-yellow);
            color: black;
        }

        /* Botones Acción */
        .btn-blast {
            background-color: var(--blast-yellow); color: black; font-weight: 700; text-transform: uppercase; border: none; border-radius: 0; padding: 12px 40px; letter-spacing: 1px; transition: 0.3s; width: 100%;
        }
        .btn-blast:hover { background-color: white; box-shadow: 0 0 20px rgba(255, 255, 255, 0.5); transform: translateY(-2px); }

        .btn-back {
            background: transparent; border: 1px solid #444; color: #888; font-weight: 600; text-transform: uppercase; border-radius: 0; padding: 12px 30px; transition: all 0.3s ease; text-decoration: none; display: inline-block; text-align: center; width: 100%;
        }
        .btn-back:hover { border-color: var(--text-main); color: var(--text-main); background-color: rgba(255, 255, 255, 0.05); }
        
        .actions-container { display: flex; gap: 15px; margin-top: 2rem; }
        @media (max-width: 576px) { .actions-container { flex-direction: column-reverse; } }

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
                     <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/Inicio">Inicio</a>
                     </li>

                     <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">Jugadores</a>
                        <ul class="dropdown-menu dropdown-menu-dark">
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/Jugador/Registrar">Agregar</a></li>
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/Jugador/Buscar">Ver tabla</a></li>
                        </ul>
                    </li>

                     <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle active" href="#" data-bs-toggle="dropdown">Equipos</a>
                        <ul class="dropdown-menu dropdown-menu-dark">
                            <li><a class="dropdown-item active" href="${pageContext.request.contextPath}/Equipo/Registrar">Agregar</a></li>
                            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/Equipo/Buscar">Ver tabla</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-5 mb-5">
        <div class="row justify-content-center">
            <div class="col-lg-6 col-md-8">
                
                <div class="text-center mb-4 animate__animated animate__fadeInDown">
                    <h2 class="fw-bold text-uppercase"><i class="fa-solid fa-shield-halved text-warning"></i> Registrar Equipo</h2>
                    <small class="text-secondary">Ingrese los datos oficiales y el logotipo</small>
                </div>

                <div class="card-registration animate__animated animate__fadeInUp">
                    
                    <form action="${pageContext.request.contextPath}/Equipo/Registrar" method="post" enctype="multipart/form-data">

                        <div class="mb-4">
                            <label class="form-label"><i class="fa-solid fa-users-viewfinder"></i> Nombre del Equipo</label>
                            <input type="text" name="txtNombre" class="form-control form-control-dark" placeholder="Ej: Team Spirit" required>
                        </div>

                        <div class="mb-4">
						    <label class="form-label"><i class="fa-solid fa-server"></i> Servidor (Región)</label>
						    
						    <select class="form-select form-control-dark" name="txtServidor" required>
						        <option value="" disabled selected>-- Seleccione Región --</option>
						        
						        <option value="WEU (Europa Occidental)">WEU (Europa Occidental)</option>
						        <option value="EEU (Europa del Este)">EEU (Europa del Este)</option>
						        <option value="CN (China)">CN (China)</option>
						        <option value="SEA (Sudeste Asiático)">SEA (Sudeste Asiático)</option>
						        <option value="NA (Norteamérica)">NA (Norteamérica)</option>
						        <option value="SA (Sudamérica)">SA (Sudamérica)</option>
						        <option value="MENA (Medio Oriente)">MENA (Medio Oriente)</option>
						    </select>
						</div>

                        <div class="mb-4">
                            <label class="form-label"><i class="fa-solid fa-image"></i> Logo del Equipo</label>
                            <input type="file" name="fileFoto" class="form-control form-control-dark form-control-file" accept="image/*" required>
                            <div class="form-text text-muted small mt-2">
                                <i class="fa-solid fa-info-circle"></i> Sube una imagen PNG o JPG (Recomendado 500x500px)
                            </div>
                        </div>

                        <div class="actions-container">
                            <div class="flex-grow-1">
                                <a href="${pageContext.request.contextPath}/Equipo/Buscar" class="btn btn-back">
                                    <i class="fa-solid fa-arrow-left me-2"></i> Volver
                                </a>
                            </div>
                            <div class="flex-grow-1">
                                <button class="btn btn-blast" type="submit">
                                    <i class="fa-solid fa-check me-2"></i> REGISTRAR
                                </button>
                            </div>
                        </div>

                    </form>
                </div>

            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    
    <% if (request.getAttribute("ok") != null) { 
       boolean ok = Boolean.parseBoolean(request.getAttribute("ok").toString()); %>
        <script>
            Swal.fire({
                title: "<%= ok ? "¡REGISTRO EXITOSO!" : "ERROR" %>",
                text: "<%= ok ? "El equipo y su logo se han guardado correctamente." : "Hubo un problema al procesar la solicitud." %>",
                icon: "<%= ok ? "success" : "error" %>",
                background: '#0b0c10', 
                color: '#fff', 
                confirmButtonColor: '#f8e71c',
                confirmButtonText: '<span style="color:black; font-weight:bold">ENTENDIDO</span>'
            });
        </script>
    <% } %>

</body>
</html>