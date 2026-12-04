<?php

namespace App\Http\Controllers;

use App\Services\RolService;
use DomainException;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class RolController extends Controller
{
    public function __construct(
        private RolService $service
    ) {
    }

    public function index(): View
    {
        return view('roles.index', ['roles' => $this->service->listarRoles()]);
    }

    public function crear(): View
    {
        return view('roles.formulario', ['rol' => null]);
    }

    public function guardar(Request $request): RedirectResponse
    {
        $datos = $this->validar($request);

        try {
            $this->service->crearRol($datos);
        } catch (DomainException $e) {
            return back()->withErrors(['roles' => $e->getMessage()])->withInput();
        }

        return redirect()->route('roles.index')->with('exito', 'Rol creado correctamente.');
    }

    public function editar(int $id): View
    {
        try {
            $rol = $this->service->consultarRol($id);
        } catch (DomainException) {
            abort(404);
        }

        return view('roles.formulario', ['rol' => $rol]);
    }

    public function actualizar(Request $request, int $id): RedirectResponse
    {
        $datos = $this->validar($request);

        try {
            $this->service->actualizarRol($id, $datos);
        } catch (DomainException $e) {
            return back()->withErrors(['roles' => $e->getMessage()])->withInput();
        }

        return redirect()->route('roles.index')->with('exito', 'Rol actualizado correctamente.');
    }

    public function cambiarEstado(int $id): RedirectResponse
    {
        try {
            $this->service->activarInactivarRol($id);
        } catch (DomainException $e) {
            return redirect()->route('roles.index')->withErrors(['roles' => $e->getMessage()]);
        }

        return redirect()->route('roles.index')->with('exito', 'Estado del rol actualizado.');
    }

    private function validar(Request $request): array
    {
        return $request->validate([
            'nombre_rol' => ['required', 'string', 'max:80'],
            'descripcion_rol' => ['nullable', 'string', 'max:255'],
        ]);
    }
}