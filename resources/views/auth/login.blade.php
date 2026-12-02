<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Iniciar sesión - SIC</title>
    <style>
        body { font-family: system-ui, sans-serif; background: #f2f4f7; display: grid; place-items: center; min-height: 100vh; margin: 0; }
        .tarjeta { background: #fff; padding: 2rem; border-radius: 8px; width: 100%; max-width: 360px; box-shadow: 0 2px 10px rgba(0,0,0,.1); }
        h1 { margin: 0 0 .25rem; font-size: 1.4rem; }
        p.sub { margin: 0 0 1.5rem; color: #666; font-size: .9rem; }
        label { display: block; margin-bottom: .25rem; font-size: .9rem; }
        input { width: 100%; padding: .6rem; margin-bottom: 1rem; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
        button { width: 100%; padding: .7rem; background: #1d4ed8; color: #fff; border: 0; border-radius: 4px; font-size: 1rem; cursor: pointer; }
        .error { background: #fee2e2; color: #991b1b; padding: .6rem .75rem; border-radius: 4px; margin-bottom: 1rem; font-size: .9rem; }
    </style>
</head>
<body>
    <div class="tarjeta">
        <h1>Sistema de Información y Comunicación</h1>
        <p class="sub">Arista Colombia</p>

        @if ($errors->any())
            <div class="error">{{ $errors->first() }}</div>
        @endif

        <form method="POST" action="{{ route('login.enviar') }}">
            @csrf

            <label for="nombre_usuario">Usuario</label>
            <input type="text" id="nombre_usuario" name="nombre_usuario"
                   value="{{ old('nombre_usuario') }}" required autofocus>

            <label for="contrasena">Contraseña</label>
            <input type="password" id="contrasena" name="contrasena" required>

            <button type="submit">Ingresar</button>
        </form>
    </div>
</body>
</html>