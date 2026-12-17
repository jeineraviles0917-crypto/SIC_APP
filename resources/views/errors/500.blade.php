<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>500 Error del Servidor - SIC Arista Colombia</title>
    <link rel="icon" href="{{ asset('img/logo-sic.jpeg') }}">
    <link rel="stylesheet" href="{{ asset('css/sic.css') }}">
    <style>
        .error-container { min-height: 100vh; display: flex; align-items: center; justify-content: center; background: linear-gradient(135deg, #0b2a5f 0%, #1556b8 60%, #1f7a3a 100%); padding: 24px; }
        .error-card { background: #fff; border-radius: 20px; padding: 40px; max-width: 480px; width: 100%; text-align: center; box-shadow: 0 24px 60px rgba(0,0,0,0.3); }
        .error-code { font-size: 5rem; font-weight: 800; color: #b91c1c; line-height: 1; margin-bottom: 12px; }
        .error-title { font-size: 1.5rem; font-weight: 700; color: #1e2a3d; margin-bottom: 10px; }
        .error-message { color: #64748b; font-size: 0.95rem; margin-bottom: 24px; line-height: 1.5; }
        .error-btn { display: inline-block; background: #1556b8; color: #fff; padding: 12px 24px; border-radius: 10px; font-weight: 600; text-decoration: none; transition: background 0.2s; }
        .error-btn:hover { background: #123f8c; text-decoration: none; color: #fff; }
        .error-logo { width: 130px; height: auto; margin: 0 auto 20px; display: block; }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-card">
            <img src="{{ asset('img/logo-sic.jpeg') }}" alt="SIC Arista" class="error-logo">
            <div class="error-code">500</div>
            <div class="error-title">Error Interno del Servidor</div>
            <p class="error-message">Ha ocurrido un error inesperado procesando su solicitud en el Sistema de Información y Comunicación (SIC). Nuestro equipo técnico ha sido notificado.</p>
            <a href="{{ url('/dashboard') }}" class="error-btn">Volver al Inicio</a>
        </div>
    </div>
</body>
</html>
