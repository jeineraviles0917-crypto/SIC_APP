@extends('layouts.app')
@section('titulo', 'Autorizaciones pendientes')

@section('contenido')
<div class="page-head">
    <div><h1>Autorizaciones pendientes</h1><p>Solicitudes que esperan tu decisión.</p></div>
</div>

<div class="panel">
    <table>
        <thead><tr><th>Radicado</th><th>Solicitante</th><th>Tipo</th><th>Fecha solicitud</th><th>Fecha límite</th><th></th></tr></thead>
        <tbody>
            @forelse ($pendientes as $p)
                <tr>
                    <td>#{{ $p->id_solicitud }}</td>
                    <td>{{ $p->solicitud?->empleado?->nombre_completo }}</td>
                    <td>{{ $p->solicitud?->tipo?->nombre_tipo_solicitud }}</td>
                    <td>{{ $p->solicitud?->fecha_solicitud?->format('d/m/Y') }}</td>
                    <td>{{ $p->fecha_limite?->format('d/m/Y') }}</td>
                    <td><a class="btn btn-sm" href="{{ route('autorizaciones.show', $p->id_autorizaciones) }}">Revisar</a></td>
                </tr>
            @empty
                <tr><td colspan="6" class="vacio">No tienes autorizaciones pendientes.</td></tr>
            @endforelse
        </tbody>
    </table>
</div>
@endsection