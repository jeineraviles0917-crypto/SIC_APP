@extends('layouts.app')
@section('titulo', $cargo ? 'Editar cargo' : 'Nuevo cargo')

@section('contenido')
<div class="page-head">
    <div><h1>{{ $cargo ? 'Editar cargo' : 'Nuevo cargo' }}</h1></div>
    <a class="btn btn-sec" href="{{ route('cargos.index') }}">&larr; Volver a cargos</a>
</div>

<div class="panel form-estrecho">
    @if ($errors->any())
        <div class="msg error">{{ $errors->first() }}</div>
    @endif

    <form method="POST" action="{{ $cargo ? route('cargos.actualizar', $cargo->id_cargo) : route('cargos.guardar') }}">
        @csrf
        @if ($cargo)
            @method('PUT')
        @endif

        <label for="nombre_cargo">Nombre</label>
        <input type="text" id="nombre_cargo" name="nombre_cargo" maxlength="100" required
               value="{{ old('nombre_cargo', $cargo?->nombre_cargo) }}">

        <label for="descripcion_cargo">Descripción</label>
        <textarea id="descripcion_cargo" name="descripcion_cargo" rows="3" maxlength="500">{{ old('descripcion_cargo', $cargo?->descripcion_cargo) }}</textarea>

        <button type="submit" class="btn-verde">{{ $cargo ? 'Guardar cambios' : 'Crear cargo' }}</button>
    </form>
</div>
@endsection