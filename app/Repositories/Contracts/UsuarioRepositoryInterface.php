<?php

namespace App\Repositories\Contracts;

use App\Models\Usuario;
use Illuminate\Database\Eloquent\Collection;

interface UsuarioRepositoryInterface
{
    public function findAll(): Collection;

    public function findById(int $id): ?Usuario;

    public function findByNombreUsuario(string $nombreUsuario): ?Usuario;

    public function findByCorreoElectronico(string $correo): ?Usuario;

    public function save(array $data, ?int $id = null): Usuario;

    public function delete(int $id): bool;

    public function registrarIntentoFallido(Usuario $usuario): Usuario;

    public function reiniciarIntentos(Usuario $usuario): Usuario;

    public function cambiarEstadoCuenta(Usuario $usuario, string $estado): Usuario;
}