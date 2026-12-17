<?php

namespace App\Http\Controllers;

use App\Repositories\Contracts\EmpleadoRepositoryInterface;
use App\Services\EmpleadoJefeService;
use DomainException;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class EmpleadoJefeController extends Controller
{
    public function __construct(
        private EmpleadoJefeService $service,
        private EmpleadoRepositoryInterface $empleados
    ) {
    }

    public function index(): View
    {
        return view('jefes.index', [
            'relaciones' => $this->service->listarRelaciones(),
            'empleados' => $this->empleados->findAll(),
        ]);
    }

    public function guardar(Request $request): RedirectResponse
    {
        $datos = $request->validate([
            'id_empleado' => ['required', 'integer', 'different:id_jefe'],
            'id_jefe' => ['required', 'integer'],
            'fecha_inicio' => ['nullable', 'date'],
        ]);

        try {
            $this->service->asignarJefe($datos);
        } catch (DomainException $e) {
            return back()->withErrors(['jefes' => $e->getMessage()])->withInput();
        }

        return redirect()->route('jefes.index')->with('exito', 'Jefe inmediato asignado correctamente.');
    }

    public function finalizar(int $id): RedirectResponse
    {
        try {
            $this->service->finalizarRelacion($id);
        } catch (DomainException $e) {
            return redirect()->route('jefes.index')->withErrors(['jefes' => $e->getMessage()]);
        }

        return redirect()->route('jefes.index')->with('exito', 'Relación de jefatura finalizada.');
    }
}
