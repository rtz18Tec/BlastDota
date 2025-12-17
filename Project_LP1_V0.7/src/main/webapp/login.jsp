<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Acceso Staff - BLAST Slam</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Rajdhani:wght@400;600;700&display=swap" rel="stylesheet">
    
    <style>
        body { background-color: #0b0c10; color: white; font-family: 'Rajdhani', sans-serif; height: 100vh; display: flex; align-items: center; justify-content: center; }
        .login-card { background: #141416; border: 1px solid #333; padding: 40px; width: 100%; max-width: 400px; box-shadow: 0 0 30px rgba(0, 243, 255, 0.1); border-top: 4px solid #f8e71c; }
        .form-control { background: #0b0c10; border: 1px solid #333; color: white; border-radius: 0; padding: 12px; }
        .form-control:focus { background: #0b0c10; border-color: #f8e71c; color: white; box-shadow: none; }
        .btn-blast { background: #f8e71c; color: black; font-weight: bold; width: 100%; border-radius: 0; padding: 12px; text-transform: uppercase; transition: 0.3s; border: none; }
        .btn-blast:hover { background: white; box-shadow: 0 0 15px #f8e71c; }
    </style>
</head>
<body>

    <div class="login-card text-center animate__animated animate__fadeIn">
        <img src="${pageContext.request.contextPath}/assets/images/logo-blastslam.svg" width="120" class="mb-4">
        <h3 class="fw-bold mb-4 text-uppercase">Acceso Staff</h3>

        <c:if test="${not empty error}">
            <div class="alert alert-danger rounded-0 border-0 mb-4 small">
                <i class="fa-solid fa-triangle-exclamation"></i> ${error}
            </div>
        </c:if>

        <form action="Login" method="post">
            <div class="mb-3 text-start">
                <label class="text-secondary small mb-1">CORREO ELECTRÓNICO</label>
                <div class="input-group">
                    <span class="input-group-text bg-dark border-secondary text-secondary rounded-0"><i class="fa-solid fa-envelope"></i></span>
                    <input type="email" name="txtCorreo" class="form-control" required placeholder="admin@dota.com">
                </div>
            </div>
            
            <div class="mb-4 text-start">
                <label class="text-secondary small mb-1">CONTRASEÑA</label>
                <div class="input-group">
                    <span class="input-group-text bg-dark border-secondary text-secondary rounded-0"><i class="fa-solid fa-key"></i></span>
                    <input type="password" name="txtClave" class="form-control" required placeholder="••••••">
                </div>
            </div>

            <button type="submit" class="btn btn-blast">Iniciar Sesión</button>
        </form>
        
        <div class="mt-4 text-secondary small">
            Sistema de Gestión Privado v1.0
        </div>
    </div>

</body>
</html>