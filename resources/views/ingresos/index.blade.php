@extends('layouts.app')
@section('titulo', 'Ingresos y Vinculación')

@section('contenido')
<div class="page-head">
    <div><h1>Ingresos y Vinculación</h1><p>Gestión del proceso de ingreso y validación documental (HU-26, HU-39 a HU-42).</p></div>
    <a class="btn btn-verde" href="{{ route('ingresos.crear') }}">+ Nuevo ingreso</a>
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
            <tr><th>Empleado</th><th>Vacante</th><th>Responsable TH</th><th>Jefe Inmediato</th><th>Ingreso</th><th>Validación</th><th>Vinculación</th><th>Acciones</th></tr>
        </thead>
        <tbody>
            @forelse ($ingresos as $ing)
                <tr>
                    <td><strong>{{ $ing->empleado?->nombre_completo ?? '—' }}</strong></td>
                    <td>{{ $ing->vacante?->codigo_vacante ?? '—' }}</td>
                    <td>{{ $ing->responsableTH?->nombre_completo ?? '—' }}</td>
                    <td>{{ $ing->jefeInmediato?->nombre_completo ?? '—' }}</td>
                    <td><span class="estado {{ strtolower($ing->gestionar_ingreso) }}">{{ $ing->gestionar_ingreso }}</span></td>
                    <td><span class="estado {{ strtolower($ing->validacion_documental) }}">{{ $ing->validacion_documental }}</span></td>
                    <td><span class="estado {{ strtolower($ing->vinculacion) }}">{{ $ing->vinculacion }}</span></td>
                    <td>
                        <a class="btn btn-sm btn-sec" href="{{ route('ingresos.editar', $ing->id_ingreso) }}">Gestionar</a>
                    </td>
                </tr>
            @empty
                <tr><td colspan="8" class="vacio">No hay registros de ingreso.</td></tr>
            @endforelse
        </tbody>
    </table>
</div>
@endsection
