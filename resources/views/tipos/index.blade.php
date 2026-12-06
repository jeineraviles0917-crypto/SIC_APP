@extends('layouts.app')
@section('titulo', 'Tipos de solicitud')

@section('contenido')
<div class="page-head">
    <div><h1>Tipos de solicitud</h1><p>Trámites que los colaboradores pueden radicar.</p></div>
    <a class="btn btn-verde" href="{{ route('tipos.crear') }}">+ Nuevo tipo</a>
</div>

<div class="panel">
    @if ($errors->any())
        <div class="msg error">{{ $errors->first() }}</div>
    @endif

    <table>
        <thead>
            <tr><th>ID</th><th>Nombre</th><th>Descripción</th><th>Trámite</th><th>Soporte requerido</th><th>Estado</th><th>Acciones</th></tr>
        </thead>
        <tbody>
            @forelse ($tipos as $tipo)
                <tr>
                    <td>{{ $tipo->id_tipo_solicitud }}</td>
                    <td>{{ $tipo->nombre_tipo_solicitud }}</td>
                    <td>{{ $tipo->descripcion_tipo_solicitud }}</td>
                    <td>{{ $tipo->descripcion_tramite }}</td>
                    <td>{{ $tipo->soporte_documento ?? '—' }}</td>
                    <td><span class="estado {{ strtolower($tipo->estado_tipo_solicitud) }}">{{ $tipo->estado_tipo_solicitud }}</span></td>
                    <td>
                        <a class="btn btn-sm btn-sec" href="{{ route('tipos.editar', $tipo->id_tipo_solicitud) }}">Editar</a>
                        <form method="POST" action="{{ route('tipos.estado', $tipo->id_tipo_solicitud) }}" class="inline">
                            @csrf
                            @method('PATCH')
                            <button type="submit" class="btn-sm">{{ $tipo->estado_tipo_solicitud === 'Activo' ? 'Inactivar' : 'Activar' }}</button>
                        </form>
                    </td>
                </tr>
            @empty
                <tr><td colspan="7" class="vacio">No hay tipos de solicitud registrados.</td></tr>
            @endforelse
        </tbody>
    </table>
</div>
@endsection