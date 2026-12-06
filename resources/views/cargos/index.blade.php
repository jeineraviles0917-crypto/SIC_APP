@extends('layouts.app')
@section('titulo', 'Cargos')

@section('contenido')
<div class="page-head">
    <div><h1>Cargos</h1><p>Cargos de la empresa y su estado.</p></div>
    <a class="btn btn-verde" href="{{ route('cargos.crear') }}">+ Nuevo cargo</a>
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
            @forelse ($cargos as $cargo)
                <tr>
                    <td>{{ $cargo->id_cargo }}</td>
                    <td>{{ $cargo->nombre_cargo }}</td>
                    <td>{{ $cargo->descripcion_cargo }}</td>
                    <td><span class="estado {{ strtolower($cargo->estado_cargo) }}">{{ $cargo->estado_cargo }}</span></td>
                    <td>
                        <a class="btn btn-sm btn-sec" href="{{ route('cargos.editar', $cargo->id_cargo) }}">Editar</a>
                        <form method="POST" action="{{ route('cargos.estado', $cargo->id_cargo) }}" class="inline">
                            @csrf
                            @method('PATCH')
                            <button type="submit" class="btn-sm">{{ $cargo->estado_cargo === 'Activo' ? 'Inactivar' : 'Activar' }}</button>
                        </form>
                    </td>
                </tr>
            @empty
                <tr><td colspan="5" class="vacio">No hay cargos registrados.</td></tr>
            @endforelse
        </tbody>
    </table>
</div>
@endsection