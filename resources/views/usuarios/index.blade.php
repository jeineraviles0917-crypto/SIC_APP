@extends('layouts.app')
@section('titulo', 'Usuarios')

@section('contenido')
@php $yo = (int) auth()->id(); @endphp

<div class="page-head">
    <div><h1>Gestión de usuarios</h1><p>Cuentas del sistema, roles y desbloqueos.</p></div>
</div>

<div class="panel">
    @if ($errors->any())
        <div class="msg error">{{ $errors->first() }}</div>
    @endif

    <table class="tabla-compacta">
        <thead>
            <tr><th>Usuario</th><th>Documento</th><th>Correo</th><th>Rol</th><th>Estado</th><th>Intentos</th><th>Acciones</th></tr>
        </thead>
        <tbody>
            @foreach ($usuarios as $u)
                @php $esYo = (int) $u->id_usuario === $yo; @endphp
                <tr>
                    <td>{{ $u->nombre_usuario }} @if ($esYo)<em>(usted)</em>@endif</td>
                    <td>{{ $u->numero_documento }}</td>
                    <td>{{ $u->correo_electronico }}</td>
                    <td>
                        @if ($esYo)
                            {{ $u->rol?->nombre_rol }}
                        @else
                            <form method="POST" action="{{ route('usuarios.rol', $u->id_usuario) }}" class="inline">
                                @csrf
                                @method('PATCH')
                                <select name="id_rol">
                                    @foreach ($roles as $rol)
                                        <option value="{{ $rol->id_rol }}" @selected((int) $rol->id_rol === (int) $u->id_rol)>{{ $rol->nombre_rol }}</option>
                                    @endforeach
                                </select>
                                <button type="submit" class="btn-sm">Guardar</button>
                            </form>
                        @endif
                    </td>
                    <td><span class="estado {{ strtolower($u->estado_cuenta) }}">{{ $u->estado_cuenta }}</span></td>
                    <td>{{ $u->intentos_fallidos }}</td>
                    <td>
                        @if ($esYo)
                            &mdash;
                        @elseif ($u->estado_cuenta === 'Bloqueado')
                            <form method="POST" action="{{ route('usuarios.desbloquear', $u->id_usuario) }}" class="inline">
                                @csrf
                                @method('PATCH')
                                <button type="submit" class="btn-sm btn-verde">Desbloquear</button>
                            </form>
                        @else
                            <form method="POST" action="{{ route('usuarios.estado', $u->id_usuario) }}" class="inline">
                                @csrf
                                @method('PATCH')
                                <button type="submit" class="btn-sm {{ $u->estado_cuenta === 'Activo' ? 'btn-rojo' : 'btn-verde' }}">{{ $u->estado_cuenta === 'Activo' ? 'Inactivar' : 'Activar' }}</button>
                            </form>
                        @endif
                    </td>
                </tr>
            @endforeach
        </tbody>
    </table>
</div>
@endsection