@extends('layouts.app')
@section('titulo', 'Gestión de Jefes Inmediatos')

@section('contenido')
<div class="page-head">
    <div><h1>Jefes Inmediatos</h1><p>Asignación, cambio y finalización de jefes de empleados (HU-30).</p></div>
</div>

<div class="panel form-estrecho" style="max-width: 100%; margin-bottom: 24px;">
    <h2>Asignar o cambiar jefe inmediato</h2>
    @if ($errors->any())
        <div class="msg error">{{ $errors->first() }}</div>
    @endif
    @if (session('exito'))
        <div class="msg exito">{{ session('exito') }}</div>
    @endif

    <form method="POST" action="{{ route('jefes.guardar') }}" style="display: flex; gap: 15px; align-items: flex-end; flex-wrap: wrap;">
        @csrf
        <div style="flex: 1; min-width: 220px;">
            <label for="id_empleado">Colaborador / Subordinado</label>
            <select id="id_empleado" name="id_empleado" required style="width: 100%;">
                <option value="">Seleccione empleado...</option>
                @foreach ($empleados as $emp)
                    <option value="{{ $emp->id_empleado }}">{{ $emp->nombre_completo }} ({{ $emp->cargo?->nombre_cargo ?? 'Sin cargo' }})</option>
                @endforeach
            </select>
        </div>

        <div style="flex: 1; min-width: 220px;">
            <label for="id_jefe">Nuevo jefe inmediato</label>
            <select id="id_jefe" name="id_jefe" required style="width: 100%;">
                <option value="">Seleccione jefe...</option>
                @foreach ($empleados as $emp)
                    <option value="{{ $emp->id_empleado }}">{{ $emp->nombre_completo }} ({{ $emp->cargo?->nombre_cargo ?? 'Sin cargo' }})</option>
                @endforeach
            </select>
        </div>

        <div>
            <button type="submit" class="btn-verde" style="height: 42px;">Asignar jefe</button>
        </div>
    </form>
</div>

<div class="panel">
    <h2>Historial de relaciones de jefatura</h2>
    <table>
        <thead>
            <tr><th>Colaborador</th><th>Jefe Inmediato</th><th>Fecha inicio</th><th>Fecha fin</th><th>Estado</th><th>Acciones</th></tr>
        </thead>
        <tbody>
            @forelse ($relaciones as $rel)
                <tr>
                    <td><strong>{{ $rel->empleado?->nombre_completo ?? '—' }}</strong></td>
                    <td>{{ $rel->jefe?->nombre_completo ?? '—' }}</td>
                    <td>{{ $rel->fecha_inicio?->format('d/m/Y') ?? '—' }}</td>
                    <td>{{ $rel->fecha_fin?->format('d/m/Y') ?? '—' }}</td>
                    <td><span class="estado {{ strtolower($rel->estado_relacion) }}">{{ $rel->estado_relacion }}</span></td>
                    <td>
                        @if ($rel->estado_relacion === 'Vigente')
                            <form method="POST" action="{{ route('jefes.finalizar', $rel->id_empleado_jefe) }}" class="inline">
                                @csrf
                                @method('PATCH')
                                <button type="submit" class="btn-sm" style="background:#e74c3c; color:#fff;">Finalizar</button>
                            </form>
                        @else
                            —
                        @endif
                    </td>
                </tr>
            @empty
                <tr><td colspan="6" class="vacio">No hay relaciones de jefatura registradas.</td></tr>
            @endforelse
        </tbody>
    </table>
</div>
@endsection
