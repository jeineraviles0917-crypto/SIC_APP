<?php

namespace App\Http\Controllers;

use App\Services\EmpleadoService;
use DomainException;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class PerfilController extends Controller
{
    public function __construct(
        private EmpleadoService $service
    ) {
    }

    public function mostrar(Request $request): View
{
    return view('perfil.mostrar', $this->perfil($request));
}

public function editar(Request $request): View
{
    return view('perfil.editar', $this->perfil($request));
}

    public function actualizar(Request $request): RedirectResponse
    {
        $datos = $request->validate([
            'correo_personal' => ['required', 'email', 'max:150'],
            'numero_celular' => ['required', 'string', 'max:20', 'regex:/^[0-9+\s-]{7,20}$/'],
        ], [
            'numero_celular.regex' => 'El celular solo puede tener números, espacios, + o guiones (mínimo 7 dígitos).',
        ]);

        try {
            $this->service->actualizarDatosPersonales($request->user(), $datos);
        } catch (DomainException $e) {
            return back()->withErrors(['perfil' => $e->getMessage()])->withInput();
        }

        return redirect()->route('perfil.mostrar')->with('exito', 'Tus datos se actualizaron correctamente.');
    }

    private function perfil(Request $request): array
{
    try {
        return $this->service->consultarPerfil($request->user());
    } catch (DomainException) {
        abort(404);
    }
  }
}