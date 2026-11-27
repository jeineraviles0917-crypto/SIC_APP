<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>{{ $cargo ? 'Editar cargo' : 'Nuevo cargo' }} - SIC</title>
    <style>
        body { font-family: system-ui, sans-serif; margin: 2rem; max-width: 520px; }
        label { display: block; margin-bottom: .25rem; font-size: .9rem; }
        input, textarea { width: 100%; padding: .6rem; margin-bottom: 1rem; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; font-family: inherit; }
        button { padding: .6rem 1.2rem; cursor: pointer; }
        .error { background: #fee2e2; color: #991b1b; padding: .6rem .9rem; border-radius: 4px; margin-bottom: 1rem; }
    </style>
</head>
<body>
    <p><a href="{{ route('cargos.index') }}">&larr; Volver a cargos</a></p>
    <h1>{{ $cargo ? 'Editar cargo' : 'Nuevo cargo' }}</h1>

    @if ($errors->any())
        <div class="error">{{ $errors->first() }}</div>
    @endif

    <form method="POST" action="{{ $cargo ? route('cargos.actualizar', $cargo->id_cargo) : route('cargos.guardar') }}">
        @csrf
        @if ($cargo)
            @method('PUT')
        @endif

        <label for="nombre_cargo">Nombre</label>
        <input type="text" id="nombre_cargo" name="nombre_cargo" maxlength="100" required
               value="{{ old('nombre_cargo', $cargo?->nombre_cargo) }}">

        <label for="descripcion_cargo">Descripción</label>
        <textarea id="descripcion_cargo" name="descripcion_cargo" rows="3" maxlength="500">{{ old('descripcion_cargo', $cargo?->descripcion_cargo) }}</textarea>

        <button type="submit">{{ $cargo ? 'Guardar cambios' : 'Crear cargo' }}</button>
    </form>
</body>
</html>