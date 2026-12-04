<?php

namespace App\Http\Controllers;

use App\Services\SolicitudService;
use DomainException;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class GestionSolicitudController extends Controller
{
    public function __construct(
        private SolicitudService $service
    ) {
    }

    public function index(): View
    {
        return view('gestion.index', ['solicitudes' => $this->service->listarTodas()]);
    }

    public function show(Request $request, int $id): View
    {
        try {
            $solicitud = $this->service->consultarParaUsuario($request->user(), $id);
        } catch (DomainException) {
            abort(404);
        }

        return view('solicitudes.show', [
            'solicitud' => $solicitud,
            'volver' => route('gestion.index'),
            'autorizacion' => null,
            'opciones' => $this->service->opcionesRespuesta($solicitud),
        ]);
    }

    public function responder(Request $request, int $id): RedirectResponse
    {
        $datos = $request->validate([
            'estado' => ['required', 'in:Aprobada,Rechazada,Cerrada'],
            'respuesta' => ['required', 'string', 'max:1000'],
            'observacion' => ['nullable', 'string', 'max:1000'],
        ]);

        try {
            $this->service->responder($request->user(), $id, $datos);
        } catch (DomainException $e) {
            return back()->withErrors(['respuesta' => $e->getMessage()])->withInput();
        }

        return redirect()->route('gestion.show', $id)->with('exito', 'Respuesta registrada.');
    }
}