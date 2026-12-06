<?php

namespace App\Repositories;

use App\Models\Usuario;
use App\Repositories\Contracts\UsuarioRepositoryInterface;
use Illuminate\Database\Eloquent\Collection;

class UsuarioRepository implements UsuarioRepositoryInterface
{
    public function findAll(): Collection
    {
        return Usuario::with('rol')->get();
    }

    public function findById(int $id): ?Usuario
    {
        return Usuario::with('rol')->find($id);
    }

    public function findByNombreUsuario(string $nombreUsuario): ?Usuario
    {
        return Usuario::with('rol')
            ->where('nombre_usuario', $nombreUsuario)
            ->first();
    }

        public function findByCorreoElectronico(string $correo): ?Usuario
    {
        return Usuario::with('rol')
            ->where('correo_electronico', $correo)
            ->first();
    }

    public function save(array $data, ?int $id = null): Usuario
    {
        if ($id === null) {
            return Usuario::create($data);
        }

        $usuario = Usuario::findOrFail($id);
        $usuario->update($data);

        return $usuario;
    }

    public function delete(int $id): bool
    {
        return Usuario::destroy($id) > 0;
    }

    public function registrarIntentoFallido(Usuario $usuario): Usuario
    {
        $usuario->forceFill([
            'intentos_fallidos' => $usuario->intentos_fallidos + 1,
        ])->save();

        return $usuario;
    }

    public function reiniciarIntentos(Usuario $usuario): Usuario
    {
        $usuario->forceFill(['intentos_fallidos' => 0])->save();

        return $usuario;
    }

    public function cambiarEstadoCuenta(Usuario $usuario, string $estado): Usuario
    {
        $usuario->forceFill(['estado_cuenta' => $estado])->save();

        return $usuario;
    }
}