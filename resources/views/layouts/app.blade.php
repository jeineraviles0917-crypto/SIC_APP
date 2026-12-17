<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>@yield('titulo', 'Inicio') - SIC Arista Colombia</title>
    <link rel="icon" href="{{ asset('img/logo-sic.jpeg') }}">
    <link rel="stylesheet" href="{{ asset('css/sic.css') }}">
</head>
<body class="role-{{ \Illuminate\Support\Str::slug($rol ?? 'colaborador') }}">
@php
    $u = auth()->user();
    $rol = $u->rol?->nombre_rol;
    $esAdmin = $rol === 'Administrador';
    $esTH = $rol === 'Talento Humano';
    $esJefe = $rol === 'Jefe Inmediato';
    $tieneEmpleado = (bool) $u->empleado;
    $nombreMostrar = $u->empleado?->nombre_completo ?? $u->nombre_usuario;
    $inicial = strtoupper(mb_substr($nombreMostrar, 0, 1));
@endphp
<div class="app">
    <aside class="side">
        <div class="marca"><img src="{{ asset('img/logo-sic.jpeg') }}" alt="SIC - Software de Interacción y Comunicación"></div>

        <h6>Principal</h6>
        <a class="nav {{ request()->routeIs('dashboard') ? 'activo' : '' }}" href="{{ route('dashboard') }}">Inicio</a>

        @if ($tieneEmpleado)
            <h6>Mi espacio</h6>
            <a class="nav {{ request()->routeIs('perfil.*') ? 'active' : '' }}" href="{{ route('perfil.mostrar') }}">Mi perfil y cargo</a>
            <a class="nav {{ request()->routeIs('solicitudes.crear') ? 'active' : '' }}" href="{{ route('solicitudes.crear') }}">Nueva solicitud</a>
            <a class="nav {{ request()->routeIs('solicitudes.index', 'solicitudes.show') ? 'active' : '' }}" href="{{ route('solicitudes.index') }}">Mis solicitudes</a>
        @endif

        @if ($esJefe || $esTH)
            <h6>Gestión</h6>
            <a class="nav {{ request()->routeIs('autorizaciones.*') ? 'active' : '' }}" href="{{ route('autorizaciones.index') }}">Autorizaciones pendientes</a>
        @endif

        @if ($esTH)
            <a class="nav {{ request()->routeIs('gestion.*') ? 'active' : '' }}" href="{{ route('gestion.index') }}">Todas las solicitudes</a>
        @endif

        @if ($esAdmin || $esTH)
            <h6>Administración</h6>
            <a class="nav {{ request()->routeIs('cargos.*') ? 'active' : '' }}" href="{{ route('cargos.index') }}">Cargos</a>
            <a class="nav {{ request()->routeIs('tipos.*') ? 'active' : '' }}" href="{{ route('tipos.index') }}">Tipos de solicitud</a>
            <a class="nav {{ request()->routeIs('aspirantes.*') ? 'active' : '' }}" href="{{ route('aspirantes.index') }}">Aspirantes</a>
            <a class="nav {{ request()->routeIs('vacantes.*') ? 'active' : '' }}" href="{{ route('vacantes.index') }}">Vacantes</a>
            <a class="nav {{ request()->routeIs('ingresos.*') ? 'active' : '' }}" href="{{ route('ingresos.index') }}">Ingresos y Vinculación</a>
            <a class="nav {{ request()->routeIs('jefes.*') ? 'active' : '' }}" href="{{ route('jefes.index') }}">Jefes Inmediatos</a>

            <h6>Novedades y Reportes</h6>
            <a class="nav {{ request()->routeIs('novedades.*') ? 'active' : '' }}" href="{{ route('novedades.index') }}">Novedades</a>
            <a class="nav {{ request()->routeIs('reportes.*') ? 'active' : '' }}" href="{{ route('reportes.index') }}">Reportes e Indicadores</a>
            <a class="nav {{ request()->routeIs('trazabilidad.*') ? 'active' : '' }}" href="{{ route('trazabilidad.index') }}">Trazabilidad</a>
        @endif

        @if ($esAdmin)
            <a class="nav {{ request()->routeIs('usuarios.*') ? 'active' : '' }}" href="{{ route('usuarios.index') }}">Usuarios</a>
            <a class="nav {{ request()->routeIs('roles.*') ? 'active' : '' }}" href="{{ route('roles.index') }}">Roles</a>
        @endif

        <div class="pie">Arista Colombia · SIC<br>Software de Interacción y Comunicación</div>
    </aside>

    <div class="main">
        <header class="top">
            <div class="sistema">Sistema de Información y Comunicación <small>Arista Colombia</small></div>
            <div class="usuario">
                <div class="quien"><strong>{{ $nombreMostrar }}</strong><br><small><span class="badge rol-badge">{{ $rol }}</span></small></div>
                <div class="avatar">{{ $inicial }}</div>
                <form method="POST" action="{{ route('logout') }}" class="inline">
                    @csrf
                    <button type="submit" class="btn-sec">Cerrar sesión</button>
                </form>
            </div>
        </header>
        <main class="content">
            @if (session('exito'))
                <div class="msg ok">{{ session('exito') }}</div>
            @endif
            @yield('contenido')
        </main>
    </div>
</div>
@stack('scripts')
</body>
</html>