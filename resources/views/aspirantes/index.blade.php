@extends('layouts.app')
@section('titulo', 'Aspirantes')

@section('contenido')
<div class="page-head">
    <div><h1>Aspirantes</h1><p>Gestión de aspirantes registrados (HU-25).</p></div>
    <a class="btn btn-verde" href="{{ route('aspirantes.crear') }}">+ Nuevo aspirante</a>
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
            <tr><th>Documento</th><th>Nombre completo</th><th>Correo</th><th>Celular</th><th>Estado</th><th>Acciones</th></tr>
        </thead>
        <tbody>
            @forelse ($aspirantes as $asp)
                <tr>
                    <td>{{ $asp->tipo_documento }} {{ $asp->numero_documento }}</td>
                    <td><strong>{{ $asp->nombre_aspirante }} {{ $asp->apellido_aspirante }}</strong></td>
                    <td>{{ $asp->correo_electronico ?? '—' }}</td>
                    <td>{{ $asp->numero_celular ?? '—' }}</td>
                    <td><span class="estado {{ strtolower($asp->estado_aspirante) }}">{{ $asp->estado_aspirante }}</span></td>
                    <td>
                        <a class="btn btn-sm btn-sec" href="{{ route('aspirantes.editar', $asp->id_aspirante) }}">Editar</a>
                    </td>
                </tr>
            @empty
                <tr><td colspan="6" class="vacio">No hay aspirantes registrados.</td></tr>
            @endforelse
        </tbody>
    </table>
</div>
@endsection
