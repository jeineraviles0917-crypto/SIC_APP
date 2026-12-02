<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Roles - SIC</title>
    <style>
        body { font-family: system-ui, sans-serif; margin: 2rem; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ccc; padding: .5rem .75rem; text-align: left; }
        th { background: #f2f2f2; }
        form.inline { display: inline; }
        .msg { padding: .6rem .9rem; border-radius: 4px; margin-bottom: 1rem; }
        .ok { background: #dcfce7; color: #166534; }
        .error { background: #fee2e2; color: #991b1b; }
        .estado { padding: .15rem .5rem; border-radius: 999px; font-size: .8rem; }
        .activo { background: #dcfce7; color: #166534; }
        .inactivo { background: #e5e7eb; color: #374151; }
    </style>
</head>
<body>
    <p><a href="{{ route('dashboard') }}">&larr; Volver al inicio</a></p>
    <h1>Roles del sistema</h1>

    @if (session('exito'))
        <div class="msg ok">{{ session('exito') }}</div>
    @endif

    @if ($errors->any())
        <div class="msg error">{{ $errors->first() }}</div>
    @endif

    <p><a href="{{ route('roles.crear') }}">+ Nuevo rol</a></p>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Descripción</th>
                <th>Estado</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>
            @forelse ($roles as $rol)
                <tr>
                    <td>{{ $rol->id_rol }}</td>
                    <td>{{ $rol->nombre_rol }}</td>
                    <td>{{ $rol->descripcion_rol }}</td>
                    <td><span class="estado {{ strtolower($rol->estado_rol) }}">{{ $rol->estado_rol }}</span></td>
                    <td>
                        <a href="{{ route('roles.editar', $rol->id_rol) }}">Editar</a>
                        <form method="POST" action="{{ route('roles.estado', $rol->id_rol) }}" class="inline">
                            @csrf
                            @method('PATCH')
                            <button type="submit">{{ $rol->estado_rol === 'Activo' ? 'Inactivar' : 'Activar' }}</button>
                        </form>
                    </td>
                </tr>
            @empty
                <tr>
                    <td colspan="5">No hay roles registrados.</td>
                </tr>
            @endforelse
        </tbody>
    </table>
</body>
</html>