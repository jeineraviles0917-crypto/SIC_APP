@extends('layouts.app')
@section('titulo', 'Actualizar mis datos')

@section('contenido')
<div class="page-head">
    <div><h1>Actualizar mis datos</h1><p>Solo puedes modificar tus datos de contacto.</p></div>
    <a class="btn btn-sec" href="{{ route('perfil.mostrar') }}">&larr; Volver al perfil</a>
</div>

<div class="panel form-estrecho">
    @if ($errors->any())
        <div class="msg error">{{ $errors->first() }}</div>
    @endif

    <form method="POST" action="{{ route('perfil.actualizar') }}">
        @csrf
        @method('PUT')

        <label>Nombre</label>
        <input type="text" value="{{ $empleado->nombre_completo }}" disabled>

        <label for="correo_personal">Correo personal</label>
        <input type="email" id="correo_personal" name="correo_personal" maxlength="150" required
               value="{{ old('correo_personal', $empleado->correo_personal) }}">

        <label for="numero_celular">Celular</label>
        <input type="text" id="numero_celular" name="numero_celular" maxlength="20" required
               value="{{ old('numero_celular', $empleado->numero_celular) }}">

        <button type="submit" class="btn-verde">Guardar cambios</button>
    </form>
</div>
@endsection