@extends('layouts.app')
@section('titulo', 'Mis solicitudes')

@section('contenido')
<div class="page-head">
    <div><h1>Mis solicitudes</h1><p>Seguimiento de tus trámites.</p></div>
    <a class="btn btn-verde" href="{{ route('solicitudes.crear') }}">+ Nueva solicitud</a>
</div>

<div class="panel">
    <table>
        <thead>
            <tr><th>Radicado</th><th>Tipo</th><th>Descripción</th><th>Fecha</th><th>Estado</th><th></th></tr>
        </thead>
        <tbody>
            @forelse ($solicitudes as $s)
                <tr>
                    <td>#{{ $s->id_solicitud }}</td>
                    <td>{{ $s->tipo?->nombre_tipo_solicitud }}</td>
                    <td>{{ \Illuminate\Support\Str::limit($s->descripcion_solicitud, 60) }}</td>
                    <td>{{ $s->fecha_solicitud?->format('d/m/Y H:i') }}</td>
                    <td><span class="estado {{ str($s->estado_solicitud)->slug() }}">{{ $s->estado_solicitud }}</span></td>
                    <td><a class="btn btn-sm btn-sec" href="{{ route('solicitudes.show', $s->id_solicitud) }}">Ver</a></td>
                </tr>
            @empty
                <tr><td colspan="6" class="vacio">Aún no has radicado solicitudes.</td></tr>
            @endforelse
        </tbody>
    </table>
</div>
@endsection