<?php

namespace App\Http\Controllers;

use App\Services\NovedadService;
use Illuminate\Http\Request;
use Illuminate\View\View;

class NovedadController extends Controller
{
    public function __construct(
        private NovedadService $service
    ) {
    }

    public function index(): View
    {
        return view('novedades.index', [
            'novedades' => $this->service->listarNovedades(),
        ]);
    }

    public function reportes(): View
    {
        return view('reportes.index', [
            'stats' => $this->service->estadisticasReportes(),
        ]);
    }

    public function trazabilidad(): View
    {
        return view('trazabilidad.index', [
            'trazas' => $this->service->listarTrazabilidad(),
        ]);
    }
}
