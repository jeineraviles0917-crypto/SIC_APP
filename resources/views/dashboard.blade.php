@extends('layouts.app')
@section('titulo', 'Inicio')

@section('contenido')
@php
    $rol = auth()->user()->rol?->nombre_rol;
    $esAdmin = $rol === 'Administrador';
    $esTH = $rol === 'Talento Humano';
    $esJefe = $rol === 'Jefe Inmediato';
    $tieneEmpleado = (bool) auth()->user()->empleado;
@endphp

<section class="hero">
    <div>
        <h1>Hola, {{ auth()->user()->empleado?->nombre_empleado ?? auth()->user()->nombre_usuario }}</h1>
        <p>{{ $rol }} · Arista Colombia</p>
    </div>
    <div class="fecha">{{ ucfirst(now()->locale('es')->translatedFormat('l d \d\e F \d\e Y')) }}</div>
</section>

<h2>Accesos rápidos</h2>
<div class="acciones">
    @if ($tieneEmpleado)
        <a class="accion" href="{{ route('perfil.mostrar') }}"><strong>Mi perfil y cargo</strong><span>Revisa tus datos y actualiza tu contacto.</span></a>
        <a class="accion" href="{{ route('solicitudes.crear') }}"><strong>Nueva solicitud</strong><span>Radica un permiso, vacaciones, certificado u otro trámite.</span></a>
        <a class="accion" href="{{ route('solicitudes.index') }}"><strong>Mis solicitudes</strong><span>Consulta el estado y descarga tus soportes.</span></a>
    @endif

    @if ($esJefe || $esTH)
        <a class="accion" href="{{ route('autorizaciones.index') }}"><strong>Autorizaciones pendientes</strong><span>Aprueba o rechaza las solicitudes asignadas a ti.</span></a>
    @endif

    @if ($esTH)
        <a class="accion" href="{{ route('gestion.index') }}"><strong>Todas las solicitudes</strong><span>Consulta y responde los trámites del personal.</span></a>
    @endif

    @if ($esAdmin || $esTH)
        <a class="accion" href="{{ route('cargos.index') }}"><strong>Cargos</strong><span>Crea y administra los cargos de la empresa.</span></a>
        <a class="accion" href="{{ route('tipos.index') }}"><strong>Tipos de solicitud</strong><span>Configura los trámites disponibles.</span></a>
    @endif
    @if ($esAdmin)
        <a class="accion" href="{{ route('usuarios.index') }}"><strong>Usuarios</strong><span>Cuentas, roles y desbloqueos.</span></a>
        <a class="accion" href="{{ route('roles.index') }}"><strong>Roles</strong><span>Roles del sistema y su estado.</span></a>
    @endif
</div>
@endsection