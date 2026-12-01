<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Inicio - SIC</title>
    <style>
        body { font-family: system-ui, sans-serif; margin: 2rem; }
        button { padding: .5rem 1rem; cursor: pointer; }
    </style>
</head>
<body>
    @php $rolActual = auth()->user()->rol?->nombre_rol; @endphp

    <h1>Bienvenido, {{ auth()->user()->nombre_usuario }}</h1>
    <p>Rol: <strong>{{ $rolActual }}</strong></p>

    @if ($rolActual === 'Administrador')
        <p><a href="{{ route('roles.index') }}">Ver roles</a></p>
        <p><a href="{{ route('usuarios.index') }}">Gestionar usuarios</a></p>
        <p><a href="{{ route('tipos.index') }}">Configurar tipos de solicitudes</a></p>
    @endif

    @if (in_array($rolActual, ['Administrador', 'Talento Humano'], true))
        <p><a href="{{ route('cargos.index') }}">Gestionar cargos</a></p>
    @endif

    <form method="POST" action="{{ route('logout') }}">
        @csrf
        <button type="submit">Cerrar sesión</button>
    </form>
</body>
</html>