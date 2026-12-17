<?php

namespace App\Http\Controllers;

use App\Repositories\Contracts\CargoRepositoryInterface;
use App\Repositories\Contracts\EmpleadoRepositoryInterface;
use App\Services\VacanteService;
use DomainException;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class VacanteController extends Controller
{
    public function __construct(
        private VacanteService $service,
        private CargoRepositoryInterface $cargos,
        private EmpleadoRepositoryInterface $empleados
    ) {
    }

    public function index(): View
    {
        return view('vacantes.index', ['vacantes' => $this->service->listarVacantes()]);
    }

    public function crear(): View
    {
        return view('vacantes.formulario', [
            'vacante' => null,
            'cargos' => $this->cargos->findAll(),
            'empleados' => $this->empleados->findAll(),
        ]);
    }

    public function guardar(Request $request): RedirectResponse
    {
        $datos = $request->validate([
            'codigo_vacante' => ['required', 'string', 'max:30'],
            'id_cargo' => ['required', 'integer'],
            'id_solicitante' => ['required', 'integer'],
            'id_empleado_reemplazo' => ['nullable', 'integer'],
            'area' => ['required', 'string', 'max:100'],
            'motivo_vacante' => ['nullable', 'string', 'max:500'],
        ]);

        try {
            $this->service->crearVacante($datos);
        } catch (DomainException $e) {
            return back()->withErrors(['vacantes' => $e->getMessage()])->withInput();
        }

        return redirect()->route('vacantes.index')->with('exito', 'Vacante creada correctamente.');
    }

    public function editar(int $id): View
    {
        try {
            $vacante = $this->service->consultarVacante($id);
        } catch (DomainException) {
            abort(404);
        }

        return view('vacantes.formulario', [
            'vacante' => $vacante,
            'cargos' => $this->cargos->findAll(),
            'empleados' => $this->empleados->findAll(),
        ]);
    }

    public function actualizar(Request $request, int $id): RedirectResponse
    {
        $datos = $request->validate([
            'id_cargo' => ['required', 'integer'],
            'id_empleado_reemplazo' => ['nullable', 'integer'],
            'area' => ['required', 'string', 'max:100'],
            'motivo_vacante' => ['nullable', 'string', 'max:500'],
            'estado_vacante' => ['required', 'string', 'max:30'],
        ]);

        try {
            $this->service->actualizarVacante($id, $datos);
        } catch (DomainException $e) {
            return back()->withErrors(['vacantes' => $e->getMessage()])->withInput();
        }

        return redirect()->route('vacantes.index')->with('exito', 'Vacante actualizada correctamente.');
    }
}
