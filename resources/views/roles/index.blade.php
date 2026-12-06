@extends('layouts.app')
@section('titulo', 'Roles')

@section('contenido')
<div class="page-head">
    <div><h1>Roles del sistema</h1><p>Roles disponibles y su estado.</p></div>
    <a class="btn btn-verde" href="{{ route('roles.crear') }}">+ Nuevo rol</a>
</div>

<div class="panel">
    @if ($errors->any())
        <div class="msg error">{{ $errors->first() }}</div>
    @endif

    <table>
        <thead>
            <tr><th>ID</th><th>Nombre</th><th>Descripción</th><th>Estado</th><th>Acciones</th></tr>
        </thead>
        <tbody>
            @forelse ($roles as $rol)
                <tr>
                    <td>{{ $rol->id_rol }}</td>
                    <td>{{ $rol->nombre_rol }}</td>
                    <td>{{ $rol->descripcion_rol }}</td>
                    <td><span class="estado {{ strtolower($rol->estado_rol) }}">{{ $rol->estado_rol }}</span></td>
                    <td>
                        <a class="btn btn-sm btn-sec" href="{{ route('roles.editar', $rol->id_rol) }}">Editar</a>
                        <form method="POST" action="{{ route('roles.estado', $rol->id_rol) }}" class="inline">
                            @csrf
                            @method('PATCH')
                            <button type="submit" class="btn-sm {{ $rol->estado_rol === 'Activo' ? 'btn-rojo' : 'btn-verde' }}">{{ $rol->estado_rol === 'Activo' ? 'Inactivar' : 'Activar' }}</button>
                        </form>
                    </td>
                </tr>
            @empty
                <tr><td colspan="5" class="vacio">No hay roles registrados.</td></tr>
            @endforelse
        </tbody>
    </table>
</div>
@endsection