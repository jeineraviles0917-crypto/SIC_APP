@extends('layouts.app')
@section('titulo', 'Inicio')

@section('contenido')
@php
    $rol = auth()->user()->rol?->nombre_rol;
    $esAdmin = $rol === 'Administrador';
    $esTH = $rol === 'Talento Humano';
@endphp

<section class="hero">
    <div>
        <h1>Hola, {{ auth()->user()->nombre_usuario }}</h1>
        <p>{{ $rol }} · Arista Colombia</p>
    </div>
    <div class="fecha">{{ ucfirst(now()->locale('es')->translatedFormat('l d \d\e F \d\e Y')) }}</div>
</section>

<h2>Accesos rápidos</h2>
<div class="acciones">
    @if ($esAdmin || $esTH)
        <a class="accion" href="{{ route('cargos.index') }}"><strong>Cargos</strong><span>Crea y administra los cargos de la empresa.</span></a>
        <a class="accion" href="{{ route('tipos.index') }}"><strong>Tipos de solicitud</strong><span>Configura los trámites disponibles.</span></a>
    @endif
    @if ($esAdmin)
        <a class="accion" href="{{ route('usuarios.index') }}"><strong>Usuarios</strong><span>Cuentas, roles y desbloqueos.</span></a>
        <a class="accion" href="{{ route('roles.index') }}"><strong>Roles</strong><span>Roles del sistema y su estado.</span></a>
    @endif
    @if (! $esAdmin && ! $esTH)
        <div class="caja">Pronto podrás radicar solicitudes y consultar su estado desde aquí.</div>
    @endif
</div>
@endsection