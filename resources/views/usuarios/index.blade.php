<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Usuarios - SIC</title>
    <style>
        body { font-family: system-ui, sans-serif; margin: 2rem; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ccc; padding: .5rem .75rem; text-align: left; font-size: .9rem; }
        th { background: #f2f2f2; }
        form.inline { display: inline; }
        .msg { padding: .6rem .9rem; border-radius: 4px; margin-bottom: 1rem; }
        .ok { background: #dcfce7; color: #166534; }
        .error { background: #fee2e2; color: #991b1b; }
        .estado { padding: .15rem .5rem; border-radius: 999px; font-size: .8rem; }
        .activo { background: #dcfce7; color: #166534; }
        .inactivo { background: #e5e7eb; color: #374151; }
        .bloqueado { background: #fee2e2; color: #991b1b; }
    </style>
</head>
<body>
    @php $yo = (int) auth()->id(); @endphp

    <p><a href="{{ route('dashboard') }}">&larr; Volver al inicio</a></p>
    <h1>Gestión de usuarios</h1>

    @if (session('exito'))
        <div class="msg ok">{{ session('exito') }}</div>
    @endif

    @if ($errors->any())
        <div class="msg error">{{ $errors->first() }}</div>
    @endif

    <table>
        <thead>
            <tr>
                <th>Usuario</th>
                <th>Documento</th>
                <th>Correo</th>
                <th>Rol</th>
                <th>Estado</th>
                <th>Intentos</th>
                <th>Acciones</th>
            </tr>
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
                                        <option value="{{ $rol->id_rol }}" @selected((int) $rol->id_rol === (int) $u->id_rol)>
                                            {{ $rol->nombre_rol }}
                                        </option>
                                    @endforeach
                                </select>
                                <button type="submit">Guardar</button>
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
                                <button type="submit">Desbloquear</button>
                            </form>
                        @else
                            <form method="POST" action="{{ route('usuarios.estado', $u->id_usuario) }}" class="inline">
                                @csrf
                                @method('PATCH')
                                <button type="submit">{{ $u->estado_cuenta === 'Activo' ? 'Inactivar' : 'Activar' }}</button>
                            </form>
                        @endif
                    </td>
                </tr>
            @endforeach
        </tbody>
    </table>
</body>
</html>