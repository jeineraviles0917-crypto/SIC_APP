<?php

namespace App\Http\Controllers;

use App\Services\RolService;
use App\Services\UsuarioService;
use Closure;
use DomainException;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class UsuarioController extends Controller
{
    public function __construct(
        private UsuarioService $usuarios,
        private RolService $roles
    ) {
    }

    public function index(): View
    {
        return view('usuarios.index', [
            'usuarios' => $this->usuarios->listarUsuarios(),
            'roles' => $this->roles->listarRoles()->where('estado_rol', 'Activo'),
        ]);
    }

    public function desbloquear(int $id): RedirectResponse
    {
        return $this->responder(
            fn () => $this->usuarios->desbloquearCuenta($id),
            'Cuenta desbloqueada correctamente.'
        );
    }

    public function cambiarEstado(Request $request, int $id): RedirectResponse
    {
        return $this->responder(
            fn () => $this->usuarios->activarInactivarCuenta($id, (int) $request->user()->getKey()),
            'Estado de la cuenta actualizado.'
        );
    }

    public function asignarRol(Request $request, int $id): RedirectResponse
    {
        $datos = $request->validate([
            'id_rol' => ['required', 'integer'],
        ]);

        return $this->responder(
            fn () => $this->usuarios->asignarRol($id, (int) $datos['id_rol'], (int) $request->user()->getKey()),
            'Rol asignado correctamente.'
        );
    }

    private function responder(Closure $accion, string $mensaje): RedirectResponse
    {
        try {
            $accion();
        } catch (DomainException $e) {
            return redirect()->route('usuarios.index')
                ->withErrors(['usuarios' => $e->getMessage()]);
        }

        return redirect()->route('usuarios.index')->with('exito', $mensaje);
    }
}