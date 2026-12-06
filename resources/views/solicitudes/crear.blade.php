@extends('layouts.app')
@section('titulo', 'Nueva solicitud')

@section('contenido')
<div class="page-head">
    <div><h1>Nueva solicitud</h1><p>Elige el trámite, describe tu solicitud y adjunta los soportes.</p></div>
    <a class="btn btn-sec" href="{{ route('solicitudes.index') }}">&larr; Mis solicitudes</a>
</div>

<div class="panel form-estrecho">
    @if ($errors->any())
        <div class="msg error">{{ $errors->first() }}</div>
    @endif

    <form method="POST" action="{{ route('solicitudes.guardar') }}" enctype="multipart/form-data">
        @csrf

        <label for="id_tipo_solicitud">Tipo de solicitud</label>
        <select id="id_tipo_solicitud" name="id_tipo_solicitud" required>
            <option value="">Selecciona un trámite…</option>
            @foreach ($tipos as $t)
                <option value="{{ $t->id_tipo_solicitud }}"
                        data-tramite="{{ $t->descripcion_tramite }}"
                        data-soporte="{{ $t->soporte_documento }}"
                        @selected(old('id_tipo_solicitud') == $t->id_tipo_solicitud)>{{ $t->nombre_tipo_solicitud }}</option>
            @endforeach
        </select>
        <div class="info-tipo" id="info-tipo"></div>

        <label for="descripcion_solicitud">Descripción</label>
        <textarea id="descripcion_solicitud" name="descripcion_solicitud" rows="4" maxlength="1000" required>{{ old('descripcion_solicitud') }}</textarea>

        <label for="archivos">Soportes (obligatorios según el trámite)</label>
        <input type="file" id="archivos" name="archivos[]" multiple accept=".pdf,.jpg,.jpeg,.png,.doc,.docx">
        <p class="ayuda">PDF, JPG, PNG, DOC o DOCX. Máximo 5 archivos de 2 MB.</p>

        <button type="submit" class="btn-verde">Radicar solicitud</button>
    </form>
</div>
@endsection

@push('scripts')
<script>
    const select = document.getElementById('id_tipo_solicitud');
    const info = document.getElementById('info-tipo');
    function mostrarInfo() {
        const op = select.options[select.selectedIndex];
        if (!op || !op.value) { info.style.display = 'none'; return; }
        let html = '<strong>Trámite:</strong> ' + (op.dataset.tramite || 'Sin descripción');
        if (op.dataset.soporte) { html += '<br><strong>Soporte requerido:</strong> ' + op.dataset.soporte; }
        info.innerHTML = html;
        info.style.display = 'block';
    }
    select.addEventListener('change', mostrarInfo);
    mostrarInfo();

    // Evita enviar archivos de más de 2 MB (PHP descarta la petición completa si se pasa)
    const campoArchivos = document.getElementById('archivos');
    campoArchivos.form.addEventListener('submit', function (e) {
        for (const f of campoArchivos.files) {
            if (f.size > 2 * 1024 * 1024) {
                e.preventDefault();
                alert('El archivo "' + f.name + '" pesa más de 2 MB. Elige uno más liviano.');
                return;
            }
        }
    });
</script>
@endpush