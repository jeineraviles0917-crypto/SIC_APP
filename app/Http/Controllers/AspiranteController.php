<?php

namespace App\Http\Controllers;

use App\Services\AspiranteService;
use DomainException;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class AspiranteController extends Controller
{
    public function __construct(
        private AspiranteService $service
    ) {
    }

    public function index(): View
    {
        return view('aspirantes.index', ['aspirantes' => $this->service->listarAspirantes()]);
    }

    public function crear(): View
    {
        return view('aspirantes.formulario', ['aspirante' => null]);
    }

    public function guardar(Request $request): RedirectResponse
    {
        $datos = $request->validate([
            'tipo_documento' => ['required', 'string', 'max:30'],
            'numero_documento' => ['required', 'string', 'max:30'],
            'nombre_aspirante' => ['required', 'string', 'max:100'],
            'apellido_aspirante' => ['required', 'string', 'max:100'],
            'fecha_nacimiento' => ['nullable', 'date'],
            'correo_electronico' => ['nullable', 'email', 'max:150'],
            'numero_celular' => ['nullable', 'string', 'max:20'],
        ]);

        try {
            $this->service->crearAspirante($datos);
        } catch (DomainException $e) {
            return back()->withErrors(['aspirantes' => $e->getMessage()])->withInput();
        }

        return redirect()->route('aspirantes.index')->with('exito', 'Aspirante registrado correctamente.');
    }

    public function editar(int $id): View
    {
        try {
            $aspirante = $this->service->consultarAspirante($id);
        } catch (DomainException) {
            abort(404);
        }

        return view('aspirantes.formulario', ['aspirante' => $aspirante]);
    }

    public function actualizar(Request $request, int $id): RedirectResponse
    {
        $datos = $request->validate([
            'tipo_documento' => ['required', 'string', 'max:30'],
            'numero_documento' => ['required', 'string', 'max:30'],
            'nombre_aspirante' => ['required', 'string', 'max:100'],
            'apellido_aspirante' => ['required', 'string', 'max:100'],
            'fecha_nacimiento' => ['nullable', 'date'],
            'correo_electronico' => ['nullable', 'email', 'max:150'],
            'numero_celular' => ['nullable', 'string', 'max:20'],
        ]);

        try {
            $this->service->actualizarAspirante($id, $datos);
        } catch (DomainException $e) {
            return back()->withErrors(['aspirantes' => $e->getMessage()])->withInput();
        }

        return redirect()->route('aspirantes.index')->with('exito', 'Aspirante actualizado correctamente.');
    }
}
