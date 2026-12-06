<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Iniciar sesión - SIC</title>
    <link rel="icon" href="{{ asset('img/logo-sic.jpeg') }}">
    <link rel="stylesheet" href="{{ asset('css/sic.css') }}">
</head>
<body>
<div class="gl">
    <div class="gl-card">
        <img class="gl-logo" src="{{ asset('img/logo-sic.jpeg') }}" alt="SIC - Software de Interacción y Comunicación">
        <h1>Iniciar sesión</h1>
        <p class="gl-sub">Sistema de Información y Comunicación · Arista Colombia</p>

        @if ($errors->any())
            <div class="msg error">{{ $errors->first() }}</div>
        @endif

        <form method="POST" action="{{ route('login.enviar') }}">
            @csrf
            <label for="correo_electronico">Correo corporativo</label>
            <input type="email" id="correo_electronico" name="correo_electronico" value="{{ old('correo_electronico') }}" placeholder="nombre.apellido@arista.com" required autofocus>
            
            <label for="contrasena">Contraseña</label>
            <input type="password" id="contrasena" name="contrasena" required>

            <label class="gl-check">
                <input type="checkbox" id="ver-clave"> Mostrar contraseña
            </label>

            <button type="submit">Ingresar</button>
        </form>
    </div>

    <div class="gl-pie">© {{ date('Y') }} Arista Colombia · Software de Interacción y Comunicación</div>
</div>

<script>
    document.getElementById('ver-clave').addEventListener('change', function () {
        document.getElementById('contrasena').type = this.checked ? 'text' : 'password';
    });
</script>
</body>
</html>