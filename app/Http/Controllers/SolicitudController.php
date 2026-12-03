<?php

namespace App\Http\Controllers;

use App\Services\SolicitudService;
use DomainException;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class SolicitudController extends Controller
{
    public function __construct(
        private SolicitudService $service
    ) {
    }

    public function index(Request $request): View
    {
        try {
            $solicitudes = $this->service->listarMisSolicitudes($request->user());
        } catch (DomainException) {
            abort(404);
        }

        return view('solicitudes.index', ['solicitudes' => $solicitudes]);
    }

    public function crear(): View
    {
        return view('solicitudes.crear', ['tipos' => $this->service->tiposDisponibles()]);
    }

    public function guardar(Request $request): RedirectResponse
    {
        $datos = $request->validate([
            'id_tipo_solicitud' => ['required', 'integer'],
            'descripcion_solicitud' => ['required', 'string', 'max:1000'],
            'archivos' => ['nullable', 'array', 'max:5'],
            'archivos.*' => ['file', 'mimes:pdf,jpg,jpeg,png,doc,docx', 'max:2048'],
        ], [
            'archivos.max' => 'Puedes adjuntar máximo 5 archivos.',
            'archivos.*.mimes' => 'Solo se permiten archivos PDF, JPG, PNG, DOC o DOCX.',
            'archivos.*.max' => 'Cada archivo debe pesar máximo 2 MB.',
            'archivos.*.uploaded' => 'No se pudo subir el archivo (máximo 2 MB).',
        ]);

        try {
            $solicitud = $this->service->radicar($request->user(), $datos, $request->file('archivos', []));
        } catch (DomainException $e) {
            return back()->withErrors(['solicitud' => $e->getMessage()])->withInput();
        }

        return redirect()->route('solicitudes.show', $solicitud->id_solicitud)
            ->with('exito', 'Solicitud radicada correctamente. Radicado #' . $solicitud->id_solicitud . '.');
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
            'volver' => route('solicitudes.index'),
            'autorizacion' => null,
            'opciones' => [],
        ]);
    }
}