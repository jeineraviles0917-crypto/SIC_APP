@extends('layouts.app')
@section('titulo', 'Solicitud #' . $solicitud->id_solicitud)

@section('contenido')
<div class="page-head">
    <div>
        <h1>Solicitud #{{ $solicitud->id_solicitud }}</h1>
        <p>{{ $solicitud->tipo?->nombre_tipo_solicitud }}</p>
    </div>
    <a class="btn btn-sec" href="{{ $volver }}">&larr; Volver</a>
</div>

@if ($errors->any())
    <div class="msg error">{{ $errors->first() }}</div>
@endif

<div class="panel">
    <dl class="detalle">
        <div><dt>Estado</dt><dd><span class="estado {{ str($solicitud->estado_solicitud)->slug() }}">{{ $solicitud->estado_solicitud }}</span></dd></div>
        <div><dt>Solicitante</dt><dd>{{ $solicitud->empleado?->nombre_completo }}</dd></div>
        <div><dt>Cargo</dt><dd>{{ $solicitud->empleado?->cargo?->nombre_cargo ?? '—' }}</dd></div>
        <div><dt>Fecha de radicación</dt><dd>{{ $solicitud->fecha_solicitud?->format('d/m/Y H:i') }}</dd></div>
    </dl>
    <h2>Descripción</h2>
    <div class="caja">{{ $solicitud->descripcion_solicitud }}</div>
    @if ($solicitud->tipo?->descripcion_tramite)
        <p class="ayuda" style="margin-top:10px">Trámite: {{ $solicitud->tipo->descripcion_tramite }}</p>
    @endif
</div>

<div class="panel">
    <h2 style="margin-top:0">Soportes adjuntos</h2>
    <table>
        <thead><tr><th>Archivo</th><th>Tipo</th><th>Fecha</th><th>Estado</th><th></th></tr></thead>
        <tbody>
            @forelse ($solicitud->anexos as $a)
                <tr>
                    <td>{{ $a->nombre_archivo }}</td>
                    <td>{{ $a->tipo_documento }}</td>
                    <td>{{ $a->fecha_carga?->format('d/m/Y H:i') }}</td>
                    <td><span class="estado {{ str($a->estado_documento)->slug() }}">{{ $a->estado_documento }}</span></td>
                    <td><a class="btn btn-sm" href="{{ route('anexos.descargar', $a->id_documento_solicitud) }}">Descargar</a></td>
                </tr>
            @empty
                <tr><td colspan="5" class="vacio">Esta solicitud no tiene soportes.</td></tr>
            @endforelse
        </tbody>
    </table>
</div>

<div class="panel">
    <h2 style="margin-top:0">Autorizaciones</h2>
    <table>
        <thead><tr><th>Nivel</th><th>Autorizador</th><th>Decisión</th><th>Observación</th><th>Fecha límite</th><th>Fecha decisión</th></tr></thead>
        <tbody>
            @forelse ($solicitud->autorizaciones as $au)
                <tr>
                    <td>{{ $au->nivel }}</td>
                    <td>{{ $au->autorizador?->nombre_completo }}</td>
                    <td><span class="estado {{ str($au->decision ?? 'Pendiente')->slug() }}">{{ $au->decision ?? 'Pendiente' }}</span></td>
                    <td>{{ $au->observacion ?? '—' }}</td>
                    <td>{{ $au->fecha_limite?->format('d/m/Y') }}</td>
                    <td>{{ $au->fecha_decision?->format('d/m/Y H:i') ?? '—' }}</td>
                </tr>
            @empty
                <tr><td colspan="6" class="vacio">Sin autorizaciones asignadas (la revisa Talento Humano).</td></tr>
            @endforelse
        </tbody>
    </table>
</div>

@if ($solicitud->respuesta)
    <div class="panel">
        <h2 style="margin-top:0">Respuesta final</h2>
        <div class="caja"><strong>{{ $solicitud->respuesta->respuesta }}</strong>
            @if ($solicitud->respuesta->observacion_responsable)<br>{{ $solicitud->respuesta->observacion_responsable }}@endif
        </div>
        <p class="ayuda" style="margin-top:8px">
            {{ $solicitud->respuesta->usuarioResponsable?->nombre_usuario }} · {{ $solicitud->respuesta->fecha_respuesta?->format('d/m/Y H:i') }}
        </p>
    </div>
@endif

@php
    $esCertificado = str_contains(mb_strtolower((string) $solicitud->tipo?->nombre_tipo_solicitud), 'certificado laboral');
    $rolVista = auth()->user()->rol?->nombre_rol;
    $esDueno = (int) $solicitud->id_empleado === (int) auth()->user()->empleado?->id_empleado;
    $certificadoListo = $solicitud->respuesta && in_array($solicitud->estado_solicitud, ['Aprobada', 'Cerrada'], true);
@endphp
@if ($esCertificado && ($rolVista === 'Talento Humano' || ($esDueno && $certificadoListo)))
    <div class="panel">
        <h2 style="margin-top:0">Certificado laboral</h2>
        <p>{{ $certificadoListo ? 'El certificado ya fue expedido por Talento Humano.' : 'Vista previa del certificado (la solicitud aún no tiene respuesta).' }}</p>
        <a class="btn btn-verde" href="{{ route('certificados.laboral', $solicitud->id_solicitud) }}" target="_blank">Ver y descargar certificado</a>
    </div>
@endif

@if ($autorizacion)
    <div class="panel form-estrecho">
        <h2 style="margin-top:0">Tu decisión</h2>
        <form method="POST" action="{{ route('autorizaciones.decidir', $autorizacion->id_autorizaciones) }}">
            @csrf
            <label for="observacion">Observación (obligatoria si rechazas)</label>
            <textarea id="observacion" name="observacion" rows="3" maxlength="500">{{ old('observacion') }}</textarea>
            <button type="submit" name="decision" value="Aprobada" class="btn-verde">Aprobar</button>
            <button type="submit" name="decision" value="Rechazada" class="btn-rojo">Rechazar</button>
        </form>
    </div>
@endif

@if (count($opciones) > 0)
    <div class="panel form-estrecho">
        <h2 style="margin-top:0">Responder solicitud</h2>
        <form method="POST" action="{{ route('gestion.responder', $solicitud->id_solicitud) }}">
            @csrf
            <label for="estado">Estado final</label>
            <select id="estado" name="estado" required>
                @foreach ($opciones as $op)
                    <option value="{{ $op }}" @selected(old('estado') === $op)>{{ $op }}</option>
                @endforeach
            </select>

            <label for="respuesta">Respuesta al colaborador</label>
            <textarea id="respuesta" name="respuesta" rows="3" maxlength="1000" required>{{ old('respuesta') }}</textarea>

            <label for="observacion_r">Observación interna (opcional)</label>
            <textarea id="observacion_r" name="observacion" rows="2" maxlength="1000">{{ old('observacion') }}</textarea>

            <button type="submit" class="btn-verde">Registrar respuesta</button>
        </form>
    </div>
@endif
@if (auth()->user()->rol?->nombre_rol === 'Talento Humano' && ! $solicitud->respuesta && $solicitud->estado_solicitud === 'En autorizacion')
    <div class="caja">Esta solicitud está en autorización. Podrás responderla cuando el autorizador registre su decisión.</div>
@endif
@endsection