@extends('layouts.app')
@section('titulo', $vacante ? 'Editar vacante' : 'Nueva vacante')

@section('contenido')
<div class="page-head">
    <div><h1>{{ $vacante ? 'Editar vacante' : 'Nueva vacante' }}</h1></div>
    <a class="btn btn-sec" href="{{ route('vacantes.index') }}">&larr; Volver a vacantes</a>
</div>

<div class="panel form-estrecho">
    @if ($errors->any())
        <div class="msg error">{{ $errors->first() }}</div>
    @endif

    <form method="POST" action="{{ $vacante ? route('vacantes.actualizar', $vacante->id_vacante) : route('vacantes.guardar') }}">
        @csrf
        @if ($vacante)
            @method('PUT')
        @endif

        <label for="codigo_vacante">Código de vacante</label>
        <input type="text" id="codigo_vacante" name="codigo_vacante" maxlength="30" required
               value="{{ old('codigo_vacante', $vacante?->codigo_vacante) }}" {{ $vacante ? 'readonly' : '' }}
               placeholder="Ej. VAC-2026-003">

        <label for="id_cargo">Cargo requerido</label>
        <select id="id_cargo" name="id_cargo" required>
            <option value="">Seleccione un cargo...</option>
            @foreach ($cargos as $cargo)
                <option value="{{ $cargo->id_cargo }}" {{ (int) old('id_cargo', $vacante?->id_cargo) === $cargo->id_cargo ? 'selected' : '' }}>
                    {{ $cargo->nombre_cargo }}
                </option>
            @endforeach
        </select>

        <label for="id_solicitante">Empleado solicitante</label>
        <select id="id_solicitante" name="id_solicitante" required {{ $vacante ? 'disabled' : '' }}>
            <option value="">Seleccione solicitante...</option>
            @foreach ($empleados as $emp)
                <option value="{{ $emp->id_empleado }}" {{ (int) old('id_solicitante', $vacante?->id_solicitante) === $emp->id_empleado ? 'selected' : '' }}>
                    {{ $emp->nombre_completo }} ({{ $emp->cargo?->nombre_cargo ?? 'Sin cargo' }})
                </option>
            @endforeach
        </select>
        @if ($vacante)
            <input type="hidden" name="id_solicitante" value="{{ $vacante->id_solicitante }}">
        @endif

        <label for="id_empleado_reemplazo">Empleado a reemplazar (si aplica)</label>
        <select id="id_empleado_reemplazo" name="id_empleado_reemplazo">
            <option value="">Ninguno (cargo nuevo / otro)</option>
            @foreach ($empleados as $emp)
                <option value="{{ $emp->id_empleado }}" {{ (int) old('id_empleado_reemplazo', $vacante?->id_empleado_reemplazo) === $emp->id_empleado ? 'selected' : '' }}>
                    {{ $emp->nombre_completo }}
                </option>
            @endforeach
        </select>

        <label for="area">Área organizacional</label>
        <input type="text" id="area" name="area" maxlength="100" required
               value="{{ old('area', $vacante?->area) }}" placeholder="Ej. Tecnología">

        <label for="motivo_vacante">Motivo de la vacante</label>
        <textarea id="motivo_vacante" name="motivo_vacante" rows="3" maxlength="500">{{ old('motivo_vacante', $vacante?->motivo_vacante) }}</textarea>

        @if ($vacante)
            <label for="estado_vacante">Estado de la vacante</label>
            <select id="estado_vacante" name="estado_vacante" required>
                <option value="Abierta" {{ $vacante->estado_vacante === 'Abierta' ? 'selected' : '' }}>Abierta</option>
                <option value="En proceso" {{ $vacante->estado_vacante === 'En proceso' ? 'selected' : '' }}>En proceso</option>
                <option value="Cubierta" {{ $vacante->estado_vacante === 'Cubierta' ? 'selected' : '' }}>Cubierta</option>
                <option value="Cancelada" {{ $vacante->estado_vacante === 'Cancelada' ? 'selected' : '' }}>Cancelada</option>
            </select>
        @endif

        <button type="submit" class="btn-verde">{{ $vacante ? 'Guardar cambios' : 'Crear vacante' }}</button>
    </form>
</div>
@endsection
