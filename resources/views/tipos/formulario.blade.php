@extends('layouts.app')
@section('titulo', $tipo ? 'Editar tipo de solicitud' : 'Nuevo tipo de solicitud')

@section('contenido')
<div class="page-head">
    <div><h1>{{ $tipo ? 'Editar tipo de solicitud' : 'Nuevo tipo de solicitud' }}</h1></div>
    <a class="btn btn-sec" href="{{ route('tipos.index') }}">&larr; Volver a tipos de solicitud</a>
</div>

<div class="panel form-estrecho">
    @if ($errors->any())
        <div class="msg error">{{ $errors->first() }}</div>
    @endif

    <form method="POST" action="{{ $tipo ? route('tipos.actualizar', $tipo->id_tipo_solicitud) : route('tipos.guardar') }}">
        @csrf
        @if ($tipo)
            @method('PUT')
        @endif

        <label for="nombre_tipo_solicitud">Nombre</label>
        <input type="text" id="nombre_tipo_solicitud" name="nombre_tipo_solicitud" maxlength="100" required
               value="{{ old('nombre_tipo_solicitud', $tipo?->nombre_tipo_solicitud) }}">

        <label for="descripcion_tipo_solicitud">Descripción</label>
        <textarea id="descripcion_tipo_solicitud" name="descripcion_tipo_solicitud" rows="3" maxlength="500">{{ old('descripcion_tipo_solicitud', $tipo?->descripcion_tipo_solicitud) }}</textarea>

        <label for="descripcion_tramite">Trámite (quién autoriza o revisa)</label>
        <textarea id="descripcion_tramite" name="descripcion_tramite" rows="3" maxlength="500">{{ old('descripcion_tramite', $tipo?->descripcion_tramite) }}</textarea>

        <label for="soporte_documento">Soporte requerido (opcional)</label>
        <input type="text" id="soporte_documento" name="soporte_documento" maxlength="255"
               value="{{ old('soporte_documento', $tipo?->soporte_documento) }}">

        <button type="submit" class="btn-verde">{{ $tipo ? 'Guardar cambios' : 'Crear tipo de solicitud' }}</button>
    </form>
</div>
@endsection
