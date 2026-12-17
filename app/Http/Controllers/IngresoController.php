<?php

namespace App\Http\Controllers;

use App\Repositories\Contracts\EmpleadoRepositoryInterface;
use App\Repositories\Contracts\VacanteRepositoryInterface;
use App\Services\IngresoService;
use DomainException;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class IngresoController extends Controller
{
    public function __construct(
        private IngresoService $service,
        private EmpleadoRepositoryInterface $empleados,
        private VacanteRepositoryInterface $vacantes
    ) {
    }

    public function index(): View
    {
        return view('ingresos.index', ['ingresos' => $this->service->listarIngresos()]);
    }

    public function crear(): View
    {
        return view('ingresos.formulario', [
            'ingreso' => null,
            'empleados' => $this->empleados->findAll(),
            'vacantes' => $this->vacantes->findAll(),
        ]);
    }

    public function guardar(Request $request): RedirectResponse
    {
        $datos = $request->validate([
            'id_empleado' => ['required', 'integer'],
            'id_vacante' => ['required', 'integer'],
            'id_responsable_th' => ['nullable', 'integer'],
            'id_jefe_inmediato' => ['nullable', 'integer'],
            'gestionar_ingreso' => ['required', 'string'],
            'validacion_documental' => ['required', 'string'],
            'vinculacion' => ['required', 'string'],
            'controlar_cumplimientos_requisitos' => ['required', 'string'],
        ]);

        try {
            $this->service->crearIngreso($datos);
        } catch (DomainException $e) {
            return back()->withErrors(['ingresos' => $e->getMessage()])->withInput();
        }

        return redirect()->route('ingresos.index')->with('exito', 'Ingreso registrado correctamente.');
    }

    public function editar(int $id): View
    {
        try {
            $ingreso = $this->service->consultarIngreso($id);
        } catch (DomainException) {
            abort(404);
        }

        return view('ingresos.formulario', [
            'ingreso' => $ingreso,
            'empleados' => $this->empleados->findAll(),
            'vacantes' => $this->vacantes->findAll(),
        ]);
    }

    public function actualizar(Request $request, int $id): RedirectResponse
    {
        $datos = $request->validate([
            'id_responsable_th' => ['nullable', 'integer'],
            'id_jefe_inmediato' => ['nullable', 'integer'],
            'gestionar_ingreso' => ['required', 'string'],
            'validacion_documental' => ['required', 'string'],
            'vinculacion' => ['required', 'string'],
            'controlar_cumplimientos_requisitos' => ['required', 'string'],
        ]);

        try {
            $this->service->actualizarIngreso($id, $datos);
        } catch (DomainException $e) {
            return back()->withErrors(['ingresos' => $e->getMessage()])->withInput();
        }

        return redirect()->route('ingresos.index')->with('exito', 'Ingreso actualizado correctamente.');
    }
}
