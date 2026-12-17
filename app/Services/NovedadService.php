<?php

namespace App\Services;

use App\Models\RespuestaSolicitud;
use App\Models\Solicitud;
use App\Models\Autorizacion;
use Illuminate\Database\Eloquent\Collection;

class NovedadService
{
    public function listarNovedades(): Collection
    {
        return RespuestaSolicitud::with(['usuarioResponsable.empleado', 'solicitud.empleado', 'solicitud.tipo'])
            ->orderByDesc('fecha_respuesta')
            ->get();
    }

    public function estadisticasReportes(): array
    {
        return [
            'total_solicitudes' => Solicitud::count(),
            'aprobadas' => Solicitud::where('estado_solicitud', 'Aprobada')->count(),
            'rechazadas' => Solicitud::where('estado_solicitud', 'Rechazada')->count(),
            'en_autorizacion' => Solicitud::where('estado_solicitud', 'En autorizacion')->count(),
            'cerradas' => Solicitud::where('estado_solicitud', 'Cerrada')->count(),
        ];
    }

    public function listarTrazabilidad(): Collection
    {
        return Autorizacion::with(['solicitud.empleado', 'autorizador', 'usuarioResponsable'])
            ->orderByDesc('fecha_asignacion')
            ->get();
    }
}
