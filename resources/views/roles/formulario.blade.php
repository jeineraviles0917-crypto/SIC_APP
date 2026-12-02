<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>{{ $rol ? 'Editar rol' : 'Nuevo rol' }} - SIC</title>
    <style>
        body { font-family: system-ui, sans-serif; margin: 2rem; max-width: 520px; }
        label { display: block; margin-bottom: .25rem; font-size: .9rem; }
        input, textarea { width: 100%; padding: .6rem; margin-bottom: 1rem; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; font-family: inherit; }
        button { padding: .6rem 1.2rem; cursor: pointer; }
        .error { background: #fee2e2; color: #991b1b; padding: .6rem .9rem; border-radius: 4px; margin-bottom: 1rem; }
    </style>
</head>
<body>
    <p><a href="{{ route('roles.index') }}">&larr; Volver a roles</a></p>
    <h1>{{ $rol ? 'Editar rol' : 'Nuevo rol' }}</h1>

    @if ($errors->any())
        <div class="error">{{ $errors->first() }}</div>
    @endif

    <form method="POST" action="{{ $rol ? route('roles.actualizar', $rol->id_rol) : route('roles.guardar') }}">
        @csrf
        @if ($rol)
            @method('PUT')
        @endif

        <label for="nombre_rol">Nombre</label>
        <input type="text" id="nombre_rol" name="nombre_rol" maxlength="80" required
               value="{{ old('nombre_rol', $rol?->nombre_rol) }}">

        <label for="descripcion_rol">Descripción</label>
        <textarea id="descripcion_rol" name="descripcion_rol" rows="3" maxlength="255">{{ old('descripcion_rol', $rol?->descripcion_rol) }}</textarea>

        <button type="submit">{{ $rol ? 'Guardar cambios' : 'Crear rol' }}</button>
    </form>
</body>
</html>