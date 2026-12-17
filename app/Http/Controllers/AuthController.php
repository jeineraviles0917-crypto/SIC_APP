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
            'correo_electronico' => ['required', 'email'],
            'contrasena' => ['required', 'string'],
        ], [
            'correo_electronico.required' => 'Escribe tu correo corporativo.',
            'correo_electronico.email' => 'Escribe un correo válido, por ejemplo nombre.apellido@arista.com.',
            'contrasena.required' => 'Escribe tu contraseña.',
        ]);

        try {
            $usuario = $this->service->iniciarSesion(
                $datos['correo_electronico'],
                $datos['contrasena']
            );
        } catch (DomainException $e) {
            return back()
                ->withErrors(['login' => $e->getMessage()])
                ->onlyInput('correo_electronico');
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
