@extends('layouts.app')
@section('titulo', 'Mi perfil')

@section('contenido')
<div class="page-head">
    <div><h1>Mi perfil y cargo</h1><p>Tu información personal y laboral registrada en el SIC.</p></div>
    <a class="btn" href="{{ route('perfil.editar') }}">Actualizar mis datos</a>
</div>

<div class="panel">
    <h2 style="margin-top:0">Información laboral</h2>
    <dl class="detalle">
        <div><dt>Nombre completo</dt><dd>{{ $empleado->nombre_completo }}</dd></div>
        <div><dt>Documento</dt><dd>{{ $empleado->tipo_documento }} {{ $empleado->numero_documento }}</dd></div>
        <div><dt>Cargo</dt><dd>{{ $empleado->cargo?->nombre_cargo ?? '—' }}</dd></div>
        <div><dt>Jefe inmediato</dt><dd>{{ $jefe?->nombre_completo ?? 'Sin jefe asignado' }}</dd></div>
        <div><dt>Fecha de ingreso</dt><dd>{{ $empleado->fecha_ingreso?->format('d/m/Y') ?? '—' }}</dd></div>
        <div><dt>Estado laboral</dt><dd><span class="estado {{ str($empleado->estado_laboral)->slug() }}">{{ $empleado->estado_laboral }}</span></dd></div>
    </dl>
    @if ($empleado->cargo?->descripcion_cargo)
        <div class="caja">{{ $empleado->cargo->descripcion_cargo }}</div>
    @endif
</div>

<div class="panel">
    <h2 style="margin-top:0">Datos de contacto y cuenta</h2>
    <dl class="detalle">
        <div><dt>Usuario</dt><dd>{{ $empleado->usuario?->nombre_usuario }}</dd></div>
        <div><dt>Correo corporativo</dt><dd>{{ $empleado->usuario?->correo_electronico }}</dd></div>
        <div><dt>Correo personal</dt><dd>{{ $empleado->correo_personal }}</dd></div>
        <div><dt>Celular</dt><dd>{{ $empleado->numero_celular }}</dd></div>
        <div><dt>Fecha de nacimiento</dt><dd>{{ $empleado->fecha_nacimiento?->format('d/m/Y') ?? '—' }}</dd></div>
    </dl>
</div>
@endsection