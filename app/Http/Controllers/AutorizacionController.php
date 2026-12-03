<?php

namespace App\Http\Controllers;

use App\Services\AutorizacionService;
use DomainException;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class AutorizacionController extends Controller
{
    public function __construct(
        private AutorizacionService $service
    ) {
    }

    public function index(Request $request): View
    {
        return view('autorizaciones.index', ['pendientes' => $this->service->listarPendientes($request->user())]);
    }

    public function show(Request $request, int $id): View
    {
        try {
            $autorizacion = $this->service->consultar($request->user(), $id);
        } catch (DomainException) {
            abort(404);
        }

        return view('solicitudes.show', [
            'solicitud' => $autorizacion->solicitud,
            'volver' => route('autorizaciones.index'),
            'autorizacion' => $autorizacion->estaPendiente() ? $autorizacion : null,
            'opciones' => [],
        ]);
    }

    public function decidir(Request $request, int $id): RedirectResponse
    {
        $datos = $request->validate([
            'decision' => ['required', 'in:Aprobada,Rechazada'],
            'observacion' => ['nullable', 'string', 'max:500'],
        ]);

        try {
            $this->service->decidir($request->user(), $id, $datos['decision'], $datos['observacion'] ?? null);
        } catch (DomainException $e) {
            return back()->withErrors(['decision' => $e->getMessage()])->withInput();
        }

        return redirect()->route('autorizaciones.index')->with('exito', 'Tu decisión quedó registrada.');
    }
}