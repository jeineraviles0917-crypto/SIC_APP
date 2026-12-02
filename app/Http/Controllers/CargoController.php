<?php

namespace App\Http\Controllers;

use App\Services\CargoService;
use DomainException;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class CargoController extends Controller
{
    public function __construct(
        private CargoService $service
    ) {
    }

    public function index(): View
    {
        return view('cargos.index', ['cargos' => $this->service->listarCargos()]);
    }

    public function crear(): View
    {
        return view('cargos.formulario', ['cargo' => null]);
    }

    public function guardar(Request $request): RedirectResponse
    {
        $datos = $this->validar($request);

        try {
            $this->service->crearCargo($datos);
        } catch (DomainException $e) {
            return back()->withErrors(['cargos' => $e->getMessage()])->withInput();
        }

        return redirect()->route('cargos.index')->with('exito', 'Cargo creado correctamente.');
    }

    public function editar(int $id): View
    {
        try {
            $cargo = $this->service->consultarCargo($id);
        } catch (DomainException) {
            abort(404);
        }

        return view('cargos.formulario', ['cargo' => $cargo]);
    }

    public function actualizar(Request $request, int $id): RedirectResponse
    {
        $datos = $this->validar($request);

        try {
            $this->service->actualizarCargo($id, $datos);
        } catch (DomainException $e) {
            return back()->withErrors(['cargos' => $e->getMessage()])->withInput();
        }

        return redirect()->route('cargos.index')->with('exito', 'Cargo actualizado correctamente.');
    }

    public function cambiarEstado(int $id): RedirectResponse
    {
        try {
            $this->service->activarInactivarCargo($id);
        } catch (DomainException $e) {
            return redirect()->route('cargos.index')->withErrors(['cargos' => $e->getMessage()]);
        }

        return redirect()->route('cargos.index')->with('exito', 'Estado del cargo actualizado.');
    }

    private function validar(Request $request): array
    {
        return $request->validate([
            'nombre_cargo' => ['required', 'string', 'max:100'],
            'descripcion_cargo' => ['nullable', 'string', 'max:500'],
        ]);
    }
}