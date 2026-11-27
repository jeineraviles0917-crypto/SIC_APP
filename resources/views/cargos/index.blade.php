<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Cargos - SIC</title>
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
    <h1>Cargos</h1>

    @if (session('exito'))
        <div class="msg ok">{{ session('exito') }}</div>
    @endif

    @if ($errors->any())
        <div class="msg error">{{ $errors->first() }}</div>
    @endif

    <p><a href="{{ route('cargos.crear') }}">+ Nuevo cargo</a></p>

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
            @forelse ($cargos as $cargo)
                <tr>
                    <td>{{ $cargo->id_cargo }}</td>
                    <td>{{ $cargo->nombre_cargo }}</td>
                    <td>{{ $cargo->descripcion_cargo }}</td>
                    <td><span class="estado {{ strtolower($cargo->estado_cargo) }}">{{ $cargo->estado_cargo }}</span></td>
                    <td>
                        <a href="{{ route('cargos.editar', $cargo->id_cargo) }}">Editar</a>
                        <form method="POST" action="{{ route('cargos.estado', $cargo->id_cargo) }}" class="inline">
                            @csrf
                            @method('PATCH')
                            <button type="submit">{{ $cargo->estado_cargo === 'Activo' ? 'Inactivar' : 'Activar' }}</button>
                        </form>
                    </td>
                </tr>
            @empty
                <tr>
                    <td colspan="5">No hay cargos registrados.</td>
                </tr>
            @endforelse
        </tbody>
    </table>
</body>
</html>