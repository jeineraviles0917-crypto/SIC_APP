<?php

namespace App\Repositories\Contracts;

use App\Models\Rol;
use Illuminate\Database\Eloquent\Collection;

interface RolRepositoryInterface
{
    public function findAll(): Collection;

    public function findById(int $id): ?Rol;

    public function findByNombre(string $nombre): ?Rol;

    public function save(array $data, ?int $id = null): Rol;

    public function delete(int $id): bool;

    public function contarUsuariosActivos(int $idRol): int;
}