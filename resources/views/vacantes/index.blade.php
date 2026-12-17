@extends('layouts.app')
@section('titulo', 'Vacantes')

@section('contenido')
<div class="page-head">
    <div><h1>Vacantes</h1><p>Gestión y solicitud de vacantes (HU-36, HU-37).</p></div>
    <a class="btn btn-verde" href="{{ route('vacantes.crear') }}">+ Nueva vacante</a>
</div>

<div class="panel">
    @if ($errors->any())
        <div class="msg error">{{ $errors->first() }}</div>
    @endif
    @if (session('exito'))
        <div class="msg exito">{{ session('exito') }}</div>
    @endif

    <table>
        <thead>
            <tr><th>Código</th><th>Cargo</th><th>Área</th><th>Solicitante</th><th>Estado</th><th>Acciones</th></tr>
        </thead>
        <tbody>
            @forelse ($vacantes as $vac)
                <tr>
                    <td><strong>{{ $vac->codigo_vacante }}</strong></td>
                    <td>{{ $vac->cargo?->nombre_cargo ?? '—' }}</td>
                    <td>{{ $vac->area }}</td>
                    <td>{{ $vac->solicitante?->nombre_completo ?? '—' }}</td>
                    <td><span class="estado {{ strtolower($vac->estado_vacante) }}">{{ $vac->estado_vacante }}</span></td>
                    <td>
                        <a class="btn btn-sm btn-sec" href="{{ route('vacantes.editar', $vac->id_vacante) }}">Editar</a>
                    </td>
                </tr>
            @empty
                <tr><td colspan="6" class="vacio">No hay vacantes registradas.</td></tr>
            @endforelse
        </tbody>
    </table>
</div>
@endsection
