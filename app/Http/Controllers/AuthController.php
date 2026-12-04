<?php

namespace App\Http\Controllers;

use App\Services\UsuarioService;
use DomainException;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\View\View;

class AuthController extends Controller
{
    public function __construct(
        private UsuarioService $service
    ) {
    }

    public function mostrarLogin(): View
    {
        return view('auth.login');
    }

    public function iniciarSesion(Request $request): RedirectResponse
    {
        $datos = $request->validate([
            'nombre_usuario' => ['required', 'string'],
            'contrasena' => ['required', 'string'],
        ]);

        try {
            $usuario = $this->service->iniciarSesion(
                $datos['nombre_usuario'],
                $datos['contrasena']
            );
        } catch (DomainException $e) {
            return back()
                ->withErrors(['login' => $e->getMessage()])
                ->onlyInput('nombre_usuario');
        }

        Auth::login($usuario);
        $request->session()->regenerate();

        return redirect()->route('dashboard');
    }

    public function cerrarSesion(Request $request): RedirectResponse
    {
        Auth::logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();

        return redirect()->route('login');
    }
}