@extends('layouts.app')
@section('titulo', $rol ? 'Editar rol' : 'Nuevo rol')

@section('contenido')
<div class="page-head">
    <div><h1>{{ $rol ? 'Editar rol' : 'Nuevo rol' }}</h1></div>
    <a class="btn btn-sec" href="{{ route('roles.index') }}">&larr; Volver a roles</a>
</div>

<div class="panel form-estrecho">
    @if ($errors->any())
        <div class="msg error">{{ $errors->first() }}</div>
    @endif

    <form method="POST" action="{{ $rol ? route('roles.actualizar', $rol->id_rol) : route('roles.guardar') }}">
        @csrf
        @if ($rol)
            @method('PUT')
        @endif

        <label for="nombre_rol">Nombre</label>
        <input type="text" id="nombre_rol" name="nombre_rol" maxlength="80" required
               value="{{ old('nombre_rol', $rol?->nombre_rol) }}">

        <label for="descripcion_rol">Descripción</label>
        <textarea id="descripcion_rol" name="descripcion_rol" rows="3" maxlength="255">{{ old('descripcion_rol', $rol?->descripcion_rol) }}</textarea>

        <button type="submit" class="btn-verde">{{ $rol ? 'Guardar cambios' : 'Crear rol' }}</button>
    </form>
</div>
@endsection