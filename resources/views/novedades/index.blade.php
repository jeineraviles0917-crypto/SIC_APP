@extends('layouts.app')
@section('titulo', 'Novedades de Personal')

@section('contenido')
<div class="page-head">
    <div><h1>Novedades de Personal</h1><p>Historial y consulta de novedades y respuestas a solicitudes (HU-18, HU-19).</p></div>
</div>

<div class="panel">
    <table>
        <thead>
            <tr><th>Fecha</th><th>Colaborador</th><th>Tipo de solicitud</th><th>Respuesta / Novedad</th><th>Responsable TH</th></tr>
        </thead>
        <tbody>
            @forelse ($novedades as $nov)
                <tr>
                    <td>{{ $nov->fecha_respuesta?->format('d/m/Y H:i') ?? '—' }}</td>
                    <td><strong>{{ $nov->solicitud?->empleado?->nombre_completo ?? '—' }}</strong></td>
                    <td>{{ $nov->solicitud?->tipo?->nombre_tipo_solicitud ?? '—' }}</td>
                    <td>{{ $nov->respuesta }}</td>
                    <td>{{ $nov->usuarioResponsable?->empleado?->nombre_completo ?? $nov->usuarioResponsable?->nombre_usuario ?? '—' }}</td>
                </tr>
            @empty
                <tr><td colspan="5" class="vacio">No hay novedades registradas.</td></tr>
            @endforelse
        </tbody>
    </table>
</div>
@endsection
