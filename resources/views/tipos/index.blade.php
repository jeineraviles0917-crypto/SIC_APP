<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Tipos de solicitud - SIC</title>
    <style>
        body { font-family: system-ui, sans-serif; margin: 2rem; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ccc; padding: .5rem .75rem; text-align: left; vertical-align: top; }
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
    <h1>Tipos de solicitud</h1>

    @if (session('exito'))
        <div class="msg ok">{{ session('exito') }}</div>
    @endif

    @if ($errors->any())
        <div class="msg error">{{ $errors->first() }}</div>
    @endif

    <p><a href="{{ route('tipos.crear') }}">+ Nuevo tipo de solicitud</a></p>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Descripción</th>
                <th>Trámite</th>
                <th>Soporte requerido</th>
                <th>Estado</th>
                <th>Acciones</th>
            </tr>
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
                        <a href="{{ route('tipos.editar', $tipo->id_tipo_solicitud) }}">Editar</a>
                        <form method="POST" action="{{ route('tipos.estado', $tipo->id_tipo_solicitud) }}" class="inline">
                            @csrf
                            @method('PATCH')
                            <button type="submit">{{ $tipo->estado_tipo_solicitud === 'Activo' ? 'Inactivar' : 'Activar' }}</button>
                        </form>
                    </td>
                </tr>
            @empty
                <tr>
                    <td colspan="7">No hay tipos de solicitud registrados.</td>
                </tr>
            @endforelse
        </tbody>
    </table>
</body>
</html>