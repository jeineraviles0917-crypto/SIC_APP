@extends('layouts.app')
@section('titulo', $aspirante ? 'Editar aspirante' : 'Nuevo aspirante')

@section('contenido')
<div class="page-head">
    <div><h1>{{ $aspirante ? 'Editar aspirante' : 'Nuevo aspirante' }}</h1></div>
    <a class="btn btn-sec" href="{{ route('aspirantes.index') }}">&larr; Volver a aspirantes</a>
</div>

<div class="panel form-estrecho">
    @if ($errors->any())
        <div class="msg error">{{ $errors->first() }}</div>
    @endif

    <form method="POST" action="{{ $aspirante ? route('aspirantes.actualizar', $aspirante->id_aspirante) : route('aspirantes.guardar') }}">
        @csrf
        @if ($aspirante)
            @method('PUT')
        @endif

        <label for="tipo_documento">Tipo de documento</label>
        <select id="tipo_documento" name="tipo_documento" required>
            <option value="CC" {{ old('tipo_documento', $aspirante?->tipo_documento) === 'CC' ? 'selected' : '' }}>Cédula de Ciudadanía</option>
            <option value="CE" {{ old('tipo_documento', $aspirante?->tipo_documento) === 'CE' ? 'selected' : '' }}>Cédula de Extranjería</option>
            <option value="PAS" {{ old('tipo_documento', $aspirante?->tipo_documento) === 'PAS' ? 'selected' : '' }}>Pasaporte</option>
        </select>

        <label for="numero_documento">Número de documento</label>
        <input type="text" id="numero_documento" name="numero_documento" maxlength="30" required
               value="{{ old('numero_documento', $aspirante?->numero_documento) }}">

        <label for="nombre_aspirante">Nombres</label>
        <input type="text" id="nombre_aspirante" name="nombre_aspirante" maxlength="100" required
               value="{{ old('nombre_aspirante', $aspirante?->nombre_aspirante) }}">

        <label for="apellido_aspirante">Apellidos</label>
        <input type="text" id="apellido_aspirante" name="apellido_aspirante" maxlength="100" required
               value="{{ old('apellido_aspirante', $aspirante?->apellido_aspirante) }}">

        <label for="fecha_nacimiento">Fecha de nacimiento</label>
        <input type="date" id="fecha_nacimiento" name="fecha_nacimiento"
               value="{{ old('fecha_nacimiento', $aspirante?->fecha_nacimiento?->format('Y-m-d')) }}">

        <label for="correo_electronico">Correo electrónico</label>
        <input type="email" id="correo_electronico" name="correo_electronico" maxlength="150"
               value="{{ old('correo_electronico', $aspirante?->correo_electronico) }}">

        <label for="numero_celular">Número celular</label>
        <input type="text" id="numero_celular" name="numero_celular" maxlength="20"
               value="{{ old('numero_celular', $aspirante?->numero_celular) }}">

        <button type="submit" class="btn-verde">{{ $aspirante ? 'Guardar cambios' : 'Registrar aspirante' }}</button>
    </form>
</div>
@endsection
