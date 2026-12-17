@extends('layouts.app')
@section('titulo', 'Inicio')

@section('contenido')
@php
    $u = auth()->user();
    $rol = $u->rol?->nombre_rol ?? 'Colaborador';
    $esAdmin = $rol === 'Administrador';
    $esTH = $rol === 'Talento Humano';
    $esJefe = $rol === 'Jefe Inmediato';
    $nombreMostrar = $u->empleado?->nombre_empleado ?? $u->nombre_usuario;
@endphp

<!-- Banner de Bienvenida -->
<section class="welcome-banner">
  <div>
    <h1>Hola, {{ $nombreMostrar }}</h1>
    <p>{{ $rol }} · Arista Colombia</p>
  </div>
  <div class="welcome-date">{{ ucfirst(now()->locale('es')->translatedFormat('l d \d\e F \d\e Y')) }}</div>
</section>

<!-- Grid KPIs -->
<div class="kpi-grid">
  <div class="kpi-card">
    <div class="kpi-icon">👥</div>
    <div class="kpi-data">
      <small>Empleados Activos</small>
      <strong>142</strong>
      <span>+5 este mes</span>
    </div>
  </div>
  <div class="kpi-card">
    <div class="kpi-icon">📄</div>
    <div class="kpi-data">
      <small>Solicitudes Totales</small>
      <strong>28</strong>
      <span>12 pendientes</span>
    </div>
  </div>
  <div class="kpi-card">
    <div class="kpi-icon">📢</div>
    <div class="kpi-data">
      <small>Vacantes Abiertas</small>
      <strong>8</strong>
      <span>3 urgentes</span>
    </div>
  </div>
  <div class="kpi-card">
    <div class="kpi-icon">🛡️</div>
    <div class="kpi-data">
      <small>Estado del Sistema</small>
      <strong>100%</strong>
      <span>Operativo</span>
    </div>
  </div>
</div>

<div class="grid-2">
  <div class="card">
    <div class="card-header">
      <h3>Accesos Rápidos</h3>
      @if($u->empleado)
        <a href="{{ route('solicitudes.crear') }}" class="btn-primary">+ Nueva solicitud</a>
      @endif
    </div>
    <table>
      <thead>
        <tr>
          <th>Módulo / Trámite</th>
          <th>Descripción</th>
          <th>Acción</th>
        </tr>
      </thead>
      <tbody>
        @if($u->empleado)
        <tr>
          <td><strong>Mi Perfil</strong></td>
          <td>Revisa tus datos y contrato</td>
          <td><a href="{{ route('perfil.mostrar') }}" class="btn-primary" style="padding: 4px 10px; font-size: 11px;">Ver</a></td>
        </tr>
        <tr>
          <td><strong>Mis Solicitudes</strong></td>
          <td>Consulta el estado de tus trámites</td>
          <td><a href="{{ route('solicitudes.index') }}" class="btn-primary" style="padding: 4px 10px; font-size: 11px;">Consultar</a></td>
        </tr>
        @endif
        @if($esJefe || $esTH)
        <tr>
          <td><strong>Autorizaciones</strong></td>
          <td>Aprueba solicitudes de tu equipo</td>
          <td><a href="{{ route('autorizaciones.index') }}" class="btn-primary" style="padding: 4px 10px; font-size: 11px;">Gestionar</a></td>
        </tr>
        @endif
        @if($esTH || $esAdmin)
        <tr>
          <td><strong>Ingresos y Vacantes</strong></td>
          <td>Control de selección y vinculación</td>
          <td><a href="{{ route('ingresos.index') }}" class="btn-primary" style="padding: 4px 10px; font-size: 11px;">Abrir</a></td>
        </tr>
        @endif
      </tbody>
    </table>
  </div>
</div>
@endsection
