@php
    $partes = [];
    if ($tiempo) {
        if ($tiempo->y) { $partes[] = $tiempo->y . ($tiempo->y == 1 ? ' año' : ' años'); }
        if ($tiempo->m) { $partes[] = $tiempo->m . ($tiempo->m == 1 ? ' mes' : ' meses'); }
        if ($tiempo->d || ! $partes) { $partes[] = $tiempo->d . ($tiempo->d == 1 ? ' día' : ' días'); }
    }
    $textoTiempo = count($partes) > 1
        ? implode(', ', array_slice($partes, 0, -1)) . ' y ' . end($partes)
        : ($partes[0] ?? 'No disponible');

    $fecha = fn ($f) => $f ? $f->copy()->locale('es')->translatedFormat('d \d\e F \d\e Y') : '—';
    $textoSalario = $salario !== null ? '$ ' . number_format((float) $salario, 0, ',', '.') . ' COP' : 'No registrado';
@endphp
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Certificado laboral {{ $numero }}</title>
    <style>
        @page { size: A4; margin: 18mm; }
        body { font-family: 'Segoe UI', Arial, sans-serif; color: #1f2a3d; background: #eef2f9; margin: 0; line-height: 1.6; }
        .barra { max-width: 800px; margin: 18px auto 0; padding: 0 12px; display: flex; gap: 10px; justify-content: flex-end; }
        .barra button, .barra a { padding: 9px 16px; border-radius: 9px; border: 0; font: inherit; font-weight: 600; cursor: pointer; text-decoration: none; }
        .barra button { background: #52b01f; color: #fff; }
        .barra a { background: #fff; color: #0b2a5f; }
        .hoja { max-width: 800px; margin: 14px auto 30px; background: #fff; padding: 44px 56px; border-top: 6px solid #1556b8; box-shadow: 0 6px 24px rgba(16,24,40,.12); }
        .cabecera { display: flex; align-items: center; justify-content: space-between; border-bottom: 2px solid #1556b8; padding-bottom: 14px; margin-bottom: 26px; }
        .cabecera img { height: 74px; }
        .cabecera .empresa { text-align: right; color: #0b2a5f; }
        .cabecera .empresa strong { display: block; font-size: 1.15rem; }
        h1 { text-align: center; font-size: 1.5rem; letter-spacing: .08em; margin: 8px 0 2px; color: #0b2a5f; }
        .numero { text-align: center; color: #64748b; margin: 0 0 26px; }
        .centro { text-align: center; font-weight: 700; letter-spacing: .06em; margin: 22px 0; }
        p { text-align: justify; margin: 0 0 14px; }
        table { width: 100%; border-collapse: collapse; margin: 18px 0 22px; }
        td { padding: 8px 12px; border: 1px solid #d6deec; }
        td.k { width: 38%; background: #f4f7fc; font-weight: 600; color: #0b2a5f; }
        .firma { margin-top: 70px; text-align: center; }
        .firma .linea { width: 260px; border-top: 1px solid #1f2a3d; margin: 0 auto 6px; }
        .pie { margin-top: 36px; font-size: .78rem; color: #64748b; text-align: center; border-top: 1px solid #e3e9f3; padding-top: 10px; }
        @media print {
            body { background: #fff; }
            .barra { display: none; }
            .hoja { box-shadow: none; margin: 0; max-width: none; padding: 0; border-top: 0; }
        }
    </style>
</head>
<body>
    <div class="barra">
        <a href="{{ route('solicitudes.show', $solicitud->id_solicitud) }}">&larr; Volver</a>
        <button type="button" onclick="window.print()">Imprimir / Guardar como PDF</button>
    </div>

    <div class="hoja">
        <div class="cabecera">
            <img src="{{ asset('img/logo-sic.jpeg') }}" alt="SIC">
            <div class="empresa"><strong>Arista Colombia</strong>Talento Humano</div>
        </div>

        <h1>CERTIFICADO LABORAL</h1>
        <p class="numero">N.º {{ $numero }}</p>

        <p class="centro">EL ÁREA DE TALENTO HUMANO DE ARISTA COLOMBIA CERTIFICA QUE:</p>

        <p>
            <strong>{{ mb_strtoupper($empleado->nombre_completo) }}</strong>, identificado(a) con
            {{ $empleado->tipo_documento }} N.º {{ $empleado->numero_documento }},
            {{ $retirado ? 'laboró' : 'labora' }} en esta empresa desde el {{ $fecha($empleado->fecha_ingreso) }}
            {{ $retirado ? 'hasta el ' . $fecha($empleado->fecha_retiro) : 'hasta la fecha' }},
            desempeñando el cargo de <strong>{{ $empleado->cargo?->nombre_cargo ?? 'No registrado' }}</strong>.
        </p>

        <table>
            <tr><td class="k">Cargo</td><td>{{ $empleado->cargo?->nombre_cargo ?? 'No registrado' }}</td></tr>
            <tr><td class="k">Funciones</td><td>{{ $empleado->cargo?->descripcion_cargo ?? '—' }}</td></tr>
            <tr><td class="k">Fecha de ingreso</td><td>{{ $fecha($empleado->fecha_ingreso) }}</td></tr>
            <tr><td class="k">{{ $retirado ? 'Fecha de retiro' : 'Estado laboral' }}</td><td>{{ $retirado ? $fecha($empleado->fecha_retiro) : 'Vinculado actualmente' }}</td></tr>
            <tr><td class="k">Tiempo de servicio</td><td>{{ $textoTiempo }}</td></tr>
            <tr><td class="k">Salario básico mensual</td><td>{{ $textoSalario }}</td></tr>
        </table>

        <p>
            La presente certificación se expide a solicitud del interesado, el {{ $fecha($expedicion) }}.
        </p>

        <div class="firma">
            <div class="linea"></div>
            <strong>{{ $firmante?->nombre_completo ?? 'Talento Humano' }}</strong><br>
            {{ $firmante?->cargo?->nombre_cargo ?? 'Talento Humano' }}<br>
            Arista Colombia
        </div>

        <div class="pie">Documento generado por el Sistema de Información y Comunicación (SIC) · {{ $numero }}</div>
    </div>
</body>
</html>