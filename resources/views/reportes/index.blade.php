@extends('layouts.app')
@section('titulo', 'Reportes e Indicadores')

@section('contenido')
<div class="page-head">
    <div><h1>Reportes e Indicadores</h1><p>Estadísticas y resumen del estado de solicitudes y procesos (HU-20).</p></div>
</div>

<div class="panel" style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; text-align: center; margin-bottom: 24px;">
    <div style="background: rgba(21,86,184,0.1); padding: 20px; border-radius: 12px; border: 1px solid rgba(21,86,184,0.2);">
        <h3 style="margin: 0; color: #1556b8; font-size: 2rem;">{{ $stats['total_solicitudes'] }}</h3>
        <p style="margin: 5px 0 0; color: #64748b; font-weight: 600;">Total Solicitudes</p>
    </div>
    <div style="background: rgba(82,176,31,0.1); padding: 20px; border-radius: 12px; border: 1px solid rgba(82,176,31,0.2);">
        <h3 style="margin: 0; color: #52b01f; font-size: 2rem;">{{ $stats['aprobadas'] }}</h3>
        <p style="margin: 5px 0 0; color: #64748b; font-weight: 600;">Aprobadas</p>
    </div>
    <div style="background: rgba(231,76,60,0.1); padding: 20px; border-radius: 12px; border: 1px solid rgba(231,76,60,0.2);">
        <h3 style="margin: 0; color: #e74c3c; font-size: 2rem;">{{ $stats['rechazadas'] }}</h3>
        <p style="margin: 5px 0 0; color: #64748b; font-weight: 600;">Rechazadas</p>
    </div>
    <div style="background: rgba(243,156,18,0.1); padding: 20px; border-radius: 12px; border: 1px solid rgba(243,156,18,0.2);">
        <h3 style="margin: 0; color: #f39c12; font-size: 2rem;">{{ $stats['en_autorizacion'] }}</h3>
        <p style="margin: 5px 0 0; color: #64748b; font-weight: 600;">En Autorización</p>
    </div>
    <div style="background: rgba(100,116,139,0.1); padding: 20px; border-radius: 12px; border: 1px solid rgba(100,116,139,0.2);">
        <h3 style="margin: 0; color: #64748b; font-size: 2rem;">{{ $stats['cerradas'] }}</h3>
        <p style="margin: 5px 0 0; color: #64748b; font-weight: 600;">Cerradas</p>
    </div>
</div>
@endsection
