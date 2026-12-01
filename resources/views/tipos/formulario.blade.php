<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>{{ $tipo ? 'Editar tipo de solicitud' : 'Nuevo tipo de solicitud' }} - SIC</title>
    <style>
        body { font-family: system-ui, sans-serif; margin: 2rem; max-width: 520px; }
        label { display: block; margin-bottom: .25rem; font-size: .9rem; }
        input, textarea { width: 100%; padding: .6rem; margin-bottom: 1rem; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; font-family: inherit; }
        button { padding: .6rem 1.2rem; cursor: pointer; }
        .error { background: #fee2e2; color: #991b1b; padding: .6rem .9rem; border-radius: 4px; margin-bottom: 1rem; }
    </style>
</head>
<body>
    <p><a href="{{ route('tipos.index') }}">&larr; Volver a tipos de solicitud</a></p>
    <h1>{{ $tipo ? 'Editar tipo de solicitud' : 'Nuevo tipo de solicitud' }}</h1>

    @if ($errors->any())
        <div class="error">{{ $errors->first() }}</div>
    @endif

    <form method="POST" action="{{ $tipo ? route('tipos.actualizar', $tipo->id_tipo_solicitud) : route('tipos.guardar') }}">
        @csrf
        @if ($tipo)
            @method('PUT')
        @endif

        <label for="nombre_tipo_solicitud">Nombre</label>
        <input type="text" id="nombre_tipo_solicitud" name="nombre_tipo_solicitud" maxlength="100" required
               value="{{ old('nombre_tipo_solicitud', $tipo?->nombre_tipo_solicitud) }}">

        <label for="descripcion_tipo_solicitud">Descripción</label>
        <textarea id="descripcion_tipo_solicitud" name="descripcion_tipo_solicitud" rows="3" maxlength="500">{{ old('descripcion_tipo_solicitud', $tipo?->descripcion_tipo_solicitud) }}</textarea>

        <label for="descripcion_tramite">Trámite (quién autoriza o revisa)</label>
        <textarea id="descripcion_tramite" name="descripcion_tramite" rows="3" maxlength="500">{{ old('descripcion_tramite', $tipo?->descripcion_tramite) }}</textarea>

        <label for="soporte_documento">Soporte requerido (opcional)</label>
        <input type="text" id="soporte_documento" name="soporte_documento" maxlength="255"
               value="{{ old('soporte_documento', $tipo?->soporte_documento) }}">

        <button type="submit">{{ $tipo ? 'Guardar cambios' : 'Crear tipo de solicitud' }}</button>
    </form>
</body>
</html>