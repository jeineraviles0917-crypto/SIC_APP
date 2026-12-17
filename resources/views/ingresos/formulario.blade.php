@extends('layouts.app')
@section('titulo', $ingreso ? 'Gestionar ingreso' : 'Nuevo ingreso')

@section('contenido')
<div class="page-head">
    <div><h1>{{ $ingreso ? 'Gestionar ingreso' : 'Nuevo ingreso' }}</h1></div>
    <a class="btn btn-sec" href="{{ route('ingresos.index') }}">&larr; Volver a ingresos</a>
</div>

<div class="panel form-estrecho">
    @if ($errors->any())
        <div class="msg error">{{ $errors->first() }}</div>
    @endif

    <form method="POST" action="{{ $ingreso ? route('ingresos.actualizar', $ingreso->id_ingreso) : route('ingresos.guardar') }}">
        @csrf
        @if ($ingreso)
            @method('PUT')
        @endif

        <label for="id_empleado">Empleado</label>
        <select id="id_empleado" name="id_empleado" required {{ $ingreso ? 'disabled' : '' }}>
            <option value="">Seleccione empleado...</option>
            @foreach ($empleados as $emp)
                <option value="{{ $emp->id_empleado }}" {{ (int) old('id_empleado', $ingreso?->id_empleado) === $emp->id_empleado ? 'selected' : '' }}>
                    {{ $emp->nombre_completo }} ({{ $emp->numero_documento }})
                </option>
            @endforeach
        </select>
        @if ($ingreso)
            <input type="hidden" name="id_empleado" value="{{ $ingreso->id_empleado }}">
        @endif

        <label for="id_vacante">Vacante</label>
        <select id="id_vacante" name="id_vacante" required {{ $ingreso ? 'disabled' : '' }}>
            <option value="">Seleccione vacante...</option>
            @foreach ($vacantes as $vac)
                <option value="{{ $vac->id_vacante }}" {{ (int) old('id_vacante', $ingreso?->id_vacante) === $vac->id_vacante ? 'selected' : '' }}>
                    {{ $vac->codigo_vacante }} - {{ $vac->cargo?->nombre_cargo ?? '' }}
                </option>
            @endforeach
        </select>
        @if ($ingreso)
            <input type="hidden" name="id_vacante" value="{{ $ingreso->id_vacante }}">
        @endif

        <label for="id_responsable_th">Responsable Talento Humano</label>
        <select id="id_responsable_th" name="id_responsable_th">
            <option value="">Seleccione responsable TH...</option>
            @foreach ($empleados as $emp)
                <option value="{{ $emp->id_empleado }}" {{ (int) old('id_responsable_th', $ingreso?->id_responsable_th) === $emp->id_empleado ? 'selected' : '' }}>
                    {{ $emp->nombre_completo }}
                </option>
            @endforeach
        </select>

        <label for="id_jefe_inmediato">Jefe inmediato</label>
        <select id="id_jefe_inmediato" name="id_jefe_inmediato">
            <option value="">Seleccione jefe inmediato...</option>
            @foreach ($empleados as $emp)
                <option value="{{ $emp->id_empleado }}" {{ (int) old('id_jefe_inmediato', $ingreso?->id_jefe_inmediato) === $emp->id_empleado ? 'selected' : '' }}>
                    {{ $emp->nombre_completo }}
                </option>
            @endforeach
        </select>

        <label for="gestionar_ingreso">Gestionar ingreso</label>
        <select id="gestionar_ingreso" name="gestionar_ingreso" required>
            <option value="Pendiente" {{ old('gestionar_ingreso', $ingreso?->gestionar_ingreso) === 'Pendiente' ? 'selected' : '' }}>Pendiente</option>
            <option value="En proceso" {{ old('gestionar_ingreso', $ingreso?->gestionar_ingreso) === 'En proceso' ? 'selected' : '' }}>En proceso</option>
            <option value="Completado" {{ old('gestionar_ingreso', $ingreso?->gestionar_ingreso) === 'Completado' ? 'selected' : '' }}>Completado</option>
        </select>

        <label for="validacion_documental">Validación documental</label>
        <select id="validacion_documental" name="validacion_documental" required>
            <option value="Pendiente" {{ old('validacion_documental', $ingreso?->validacion_documental) === 'Pendiente' ? 'selected' : '' }}>Pendiente</option>
            <option value="En revisión" {{ old('validacion_documental', $ingreso?->validacion_documental) === 'En revisión' ? 'selected' : '' }}>En revisión</option>
            <option value="Completado" {{ old('validacion_documental', $ingreso?->validacion_documental) === 'Completado' ? 'selected' : '' }}>Completado</option>
        </select>

        <label for="vinculacion">Vinculación</label>
        <select id="vinculacion" name="vinculacion" required>
            <option value="Pendiente" {{ old('vinculacion', $ingreso?->vinculacion) === 'Pendiente' ? 'selected' : '' }}>Pendiente</option>
            <option value="Vinculado" {{ old('vinculacion', $ingreso?->vinculacion) === 'Vinculado' ? 'selected' : '' }}>Vinculado</option>
        </select>

        <label for="controlar_cumplimientos_requisitos">Control de cumplimiento de requisitos</label>
        <select id="controlar_cumplimientos_requisitos" name="controlar_cumplimientos_requisitos" required>
            <option value="Pendiente" {{ old('controlar_cumplimientos_requisitos', $ingreso?->controlar_cumplimientos_requisitos) === 'Pendiente' ? 'selected' : '' }}>Pendiente</option>
            <option value="Cumple" {{ old('controlar_cumplimientos_requisitos', $ingreso?->controlar_cumplimientos_requisitos) === 'Cumple' ? 'selected' : '' }}>Cumple</option>
            <option value="No cumple" {{ old('controlar_cumplimientos_requisitos', $ingreso?->controlar_cumplimientos_requisitos) === 'No cumple' ? 'selected' : '' }}>No cumple</option>
        </select>

        <button type="submit" class="btn-verde">{{ $ingreso ? 'Guardar cambios' : 'Registrar ingreso' }}</button>
    </form>
</div>
@endsection
