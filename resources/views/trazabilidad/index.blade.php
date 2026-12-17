@extends('layouts.app')
@section('titulo', 'Trazabilidad y Auditoría')

@section('contenido')
<div class="page-head">
    <div><h1>Trazabilidad y Auditoría</h1><p>Registro de eventos, decisiones y acciones en el sistema (HU-21).</p></div>
</div>

<div class="panel">
    <table>
        <thead>
            <tr><th>Fecha Asignación</th><th>Solicitud #</th><th>Colaborador</th><th>Autorizador</th><th>Decisión</th><th>Fecha Decisión</th></tr>
        </thead>
        <tbody>
            @forelse ($trazas as $tr)
                <tr>
                    <td>{{ $tr->fecha_asignacion?->format('d/m/Y H:i') ?? '—' }}</td>
                    <td><a href="{{ route('solicitudes.show', $tr->id_solicitud) }}">#{{ $tr->id_solicitud }}</a></td>
                    <td><strong>{{ $tr->solicitud?->empleado?->nombre_completo ?? '—' }}</strong></td>
                    <td>{{ $tr->autorizador?->nombre_completo ?? '—' }}</td>
                    <td><span class="estado {{ strtolower($tr->decision) }}">{{ $tr->decision }}</span></td>
                    <td>{{ $tr->fecha_decision?->format('d/m/Y H:i') ?? '—' }}</td>
                </tr>
            @empty
                <tr><td colspan="6" class="vacio">No hay registros de trazabilidad.</td></tr>
            @endforelse
        </tbody>
    </table>
</div>
@endsection
