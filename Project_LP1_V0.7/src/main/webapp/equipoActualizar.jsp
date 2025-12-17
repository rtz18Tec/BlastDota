<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Actualizar Equipo - BLAST Slam</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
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
        .navbar-brand { font-weight: 800; color: var(--blast-yellow) !important; text-transform: uppercase; }
        .nav-link { color: #ccc !important; font-weight: 600; text-transform: uppercase; transition: 0.3s; }
        .nav-link:hover, .nav-link.active { color: var(--blast-yellow) !important; text-shadow: 0 0 10px rgba(248, 231, 28, 0.5); }

        /* Card de Edición */
        .card-edit {
            background-color: var(--bg-panel);
            border: 1px solid #333;
            border-top: 4px solid var(--blast-yellow);
            padding: 2.5rem;
            box-shadow: 0 0 20px rgba(248, 231, 28, 0.05);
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
        .form-control-dark[readonly] {
            background-color: #1a1a1a;
            border-color: #333;
            color: #888;
            cursor: not-allowed;
        }

        /* INPUT FILE (Estilo Gamer) */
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

        /* Botones */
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

        /* Alertas */
        .alert { border-radius: 0; background-color: #141416; border: 1px solid; color: white; }
        .alert-success { border-color: #198754; background-color: rgba(25, 135, 84, 0.2); color: #75b798; }
        .alert-danger { border-color: #dc3545; background-color: rgba(220, 53, 69, 0.2); color: #ea868f; }
        .btn-close { filter: invert(1) grayscale(100%) brightness(200%); }

        /* Previsualización Logo Actual */
        .current-logo-container {
            text-align: center;
            margin-bottom: 1rem;
            padding: 10px;
            border: 1px solid #333;
            background: #000;
        }
        .current-logo {
            max-height: 100px;
            width: auto;
            object-fit: contain;
        }

    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark navbar-custom sticky-top">
  <div class="container-fluid">
    <a class="navbar-brand p-0" href="${pageContext.request.contextPath}/Inicio">
        <img src="${pageContext.request.contextPath}/assets/images/logo-blastslam.svg" alt="BLAST" height="45" class="d-inline-block align-text-top">
    </a>
  </div>
</nav>

<div class="container mt-5 mb-5">
    <div class="row justify-content-center">
        <div class="col-lg-6 col-md-8">

            <div class="text-center mb-4 animate__animated animate__fadeInDown">
                <h2 class="fw-bold text-uppercase"><i class="fa-solid fa-pen-to-square text-warning"></i> Actualizar Equipo</h2>
                <small class="text-secondary">Modificar información y logotipo</small>
            </div>

            <c:if test="${not empty atrTitulo}">
                <div class="alert ${atrOk ? 'alert-success' : 'alert-danger'} alert-dismissible fade show animate__animated animate__headShake" role="alert">
                    <strong><i class="${atrOk ? 'fa-solid fa-check-circle' : 'fa-solid fa-triangle-exclamation'}"></i> ${atrTitulo}</strong> — ${atrMensaje}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="card-edit animate__animated animate__fadeInUp">
                
                <form action="${pageContext.request.contextPath}/Equipo/Editar" method="post" enctype="multipart/form-data">

                    <div class="mb-4">
                        <label class="form-label">
                            <i class="fa-solid fa-hashtag"></i> ID <small class="text-muted">(No editable)</small>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text bg-dark border-secondary text-secondary rounded-0">
                                <i class="fa-solid fa-lock"></i>
                            </span>
                            <input type="number" class="form-control form-control-dark" name="numId" value="${atrEquipo.id}" readonly>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label"><i class="fa-solid fa-image"></i> Logo del Equipo</label>
                        
                        <div class="current-logo-container">
                            <small class="d-block text-muted mb-2">Logo Actual:</small>
                            <img src="${pageContext.request.contextPath}/Equipo/Imagen?id=${atrEquipo.id}" 
                                 class="current-logo" 
                                 onerror="this.style.display='none'">
                        </div>

                        <input type="file" name="fileFoto" class="form-control form-control-dark form-control-file" accept="image/*">
                        <div class="form-text text-muted small mt-2">
                            <i class="fa-solid fa-info-circle"></i> Deja este campo vacío si no quieres cambiar el logo.
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label"><i class="fa-solid fa-users-viewfinder"></i> Nombre del Equipo</label>
                        <input type="text" class="form-control form-control-dark" name="txtNombre" value="${atrEquipo.nombre}" required>
                    </div>

                    <div class="mb-4">
					    <label class="form-label"><i class="fa-solid fa-server"></i> Servidor (Región)</label>
					    
					    <select class="form-select form-control-dark" name="txtServidor" required>
					        <option value="" disabled selected>-- Seleccione Región --</option>
					        
					        <option value="WEU (Europa Occidental)" ${atrEquipo.servidor == 'WEU (Europa Occidental)' ? 'selected' : ''}>WEU (Europa Occidental)</option>
					        <option value="EEU (Europa del Este)" ${atrEquipo.servidor == 'EEU (Europa del Este)' ? 'selected' : ''}>EEU (Europa del Este)</option>
					        <option value="CN (China)" ${atrEquipo.servidor == 'CN (China)' ? 'selected' : ''}>CN (China)</option>
					        <option value="SEA (Sudeste Asiático)" ${atrEquipo.servidor == 'SEA (Sudeste Asiático)' ? 'selected' : ''}>SEA (Sudeste Asiático)</option>
					        <option value="NA (Norteamérica)" ${atrEquipo.servidor == 'NA (Norteamérica)' ? 'selected' : ''}>NA (Norteamérica)</option>
					        <option value="SA (Sudamérica)" ${atrEquipo.servidor == 'SA (Sudamérica)' ? 'selected' : ''}>SA (Sudamérica)</option>
					        <option value="MENA (Medio Oriente)" ${atrEquipo.servidor == 'MENA (Medio Oriente)' ? 'selected' : ''}>MENA (Medio Oriente)</option>
					    </select>
					</div>

                    <div class="actions-container">
                        <div class="flex-grow-1">
                            <a href="${pageContext.request.contextPath}/Equipo/Buscar" class="btn btn-back">
                                <i class="fa-solid fa-arrow-left me-2"></i> Volver
                            </a>
                        </div>

                        <div class="flex-grow-1">
                            <button type="submit" class="btn btn-blast">
                                <i class="fa-solid fa-floppy-disk me-2"></i> Guardar Cambios
                            </button>
                        </div>
                    </div>

                </form>

            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>