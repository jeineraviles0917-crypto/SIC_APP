@extends('layouts.app')
@section('titulo', 'Todas las solicitudes')

@section('contenido')
<div class="page-head">
    <div><h1>Todas las solicitudes</h1><p>Gestión de Talento Humano.</p></div>
</div>

<div class="panel">
    <table>
        <thead><tr><th>Radicado</th><th>Solicitante</th><th>Tipo</th><th>Fecha</th><th>Estado</th><th>Respuesta</th><th></th></tr></thead>
        <tbody>
            @forelse ($solicitudes as $s)
                <tr>
                    <td>#{{ $s->id_solicitud }}</td>
                    <td>{{ $s->empleado?->nombre_completo }}</td>
                    <td>{{ $s->tipo?->nombre_tipo_solicitud }}</td>
                    <td>{{ $s->fecha_solicitud?->format('d/m/Y') }}</td>
                    <td><span class="estado {{ str($s->estado_solicitud)->slug() }}">{{ $s->estado_solicitud }}</span></td>
                    <td>{{ $s->respuesta ? 'Respondida' : 'Sin respuesta' }}</td>
                    <td><a class="btn btn-sm btn-sec" href="{{ route('gestion.show', $s->id_solicitud) }}">Ver</a></td>
                </tr>
            @empty
                <tr><td colspan="7" class="vacio">No hay solicitudes registradas.</td></tr>
            @endforelse
        </tbody>
    </table>
</div>
@endsection