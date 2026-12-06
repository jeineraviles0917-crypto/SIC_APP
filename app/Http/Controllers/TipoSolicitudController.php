<?php

namespace App\Http\Controllers;

use App\Services\TipoSolicitudService;
use DomainException;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class TipoSolicitudController extends Controller
{
    public function __construct(
        private TipoSolicitudService $service
    ) {
    }

    public function index(): View
    {
        return view('tipos.index', ['tipos' => $this->service->listarTipos()]);
    }

    public function crear(): View
    {
        return view('tipos.formulario', ['tipo' => null]);
    }

    public function guardar(Request $request): RedirectResponse
    {
        $datos = $this->validar($request);

        try {
            $this->service->crearTipo($datos);
        } catch (DomainException $e) {
            return back()->withErrors(['tipos' => $e->getMessage()])->withInput();
        }

        return redirect()->route('tipos.index')->with('exito', 'Tipo de solicitud creado correctamente.');
    }

    public function editar(int $id): View
    {
        try {
            $tipo = $this->service->consultarTipo($id);
        } catch (DomainException) {
            abort(404);
        }

        return view('tipos.formulario', ['tipo' => $tipo]);
    }

    public function actualizar(Request $request, int $id): RedirectResponse
    {
        $datos = $this->validar($request);

        try {
            $this->service->actualizarTipo($id, $datos);
        } catch (DomainException $e) {
            return back()->withErrors(['tipos' => $e->getMessage()])->withInput();
        }

        return redirect()->route('tipos.index')->with('exito', 'Tipo de solicitud actualizado correctamente.');
    }

    public function cambiarEstado(int $id): RedirectResponse
    {
        try {
            $this->service->activarInactivarTipo($id);
        } catch (DomainException $e) {
            return redirect()->route('tipos.index')->withErrors(['tipos' => $e->getMessage()]);
        }

        return redirect()->route('tipos.index')->with('exito', 'Estado del tipo de solicitud actualizado.');
    }

    private function validar(Request $request): array
    {
        return $request->validate([
            'nombre_tipo_solicitud' => ['required', 'string', 'max:100'],
            'descripcion_tipo_solicitud' => ['nullable', 'string', 'max:500'],
            'descripcion_tramite' => ['nullable', 'string', 'max:500'],
            'soporte_documento' => ['nullable', 'string', 'max:255'],
        ]);
    }
}