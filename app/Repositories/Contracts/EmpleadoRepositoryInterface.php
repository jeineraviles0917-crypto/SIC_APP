<?php

namespace App\Repositories\Contracts;

use App\Models\Empleado;
use Illuminate\Database\Eloquent\Collection;

interface EmpleadoRepositoryInterface
{
    public function findAll(): Collection;

    public function findById(int $id): ?Empleado;

    public function findByUsuarioId(int $idUsuario): ?Empleado;

    public function findByDocumento(string $documento): ?Empleado;

    public function save(array $data, ?int $id = null): Empleado;

    public function delete(int $id): bool;
}